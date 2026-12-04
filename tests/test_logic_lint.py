"""Logic, governance, and Ma.3 dependency guard tests for GMRTI."""
import glob
import os
import re

import yaml


def _read_all_src(base_dir: str) -> dict[str, str]:
    files = sorted(glob.glob(os.path.join(base_dir, "src", "*.md")))
    return {
        os.path.relpath(p, base_dir): open(p, encoding="utf-8").read()
        for p in files
    }


def test_no_diachronic_leftovers_v2(base_dir):
    """Prose must describe only the current state (AGENTS.md)."""
    pat = re.compile(
        r"(?:\b(?:pre-resolution|now named|formerly|previously|prior iteration|previous iteration|v0\.[0-8])\b|\bCandidate\b)"
    )
    targets = sorted(glob.glob(os.path.join(base_dir, "src", "*.md"))) + [
        os.path.join(base_dir, p)
        for p in ("GLOSSARY.md", "METHODOLOGY.md", "ARCHITECTURE.md", "REFINEMENT.md", "README.md")
    ]
    from _gmrti_common import list_monolithic_files

    targets.extend(os.path.join(base_dir, f) for f in list_monolithic_files(base_dir))
    hits = []
    for path in targets:
        with open(path, encoding="utf-8") as f:
            for lineno, line in enumerate(f, 1):
                if pat.search(line):
                    hits.append((os.path.relpath(path, base_dir), lineno, line.strip()))
    assert not hits, f"Diachronic leftovers found: {hits}"


def test_section_cross_references_resolve(base_dir):
    """Every §N.M citation in src/ must resolve to a defined heading or clause."""
    src_map = _read_all_src(base_dir)
    defined = set()
    for txt in src_map.values():
        defined.update(re.findall(r"^##\s+SECTION\s+(\d+)", txt, flags=re.M))
        defined.update(re.findall(r"^###\s+(\d+[a-z]?)\b", txt, flags=re.M))
        defined.update(
            re.findall(r"(?:^|\s)\*\*(\d+[a-z]?(?:\.\d+[a-z0-9]*)?)\b", txt, flags=re.M)
        )
    missing = []
    for rel, txt in src_map.items():
        for lineno, line in enumerate(txt.splitlines(), 1):
            for ref in re.findall(r"§(\d+[a-z]?(?:\.\d+[a-z0-9]*)?)", line):
                if ref not in defined:
                    missing.append((rel, lineno, f"§{ref}"))
    assert not missing, f"Unresolved § citations: {missing}"


def test_specs_ma3_dependency_invariant(base_dir):
    """Ma.3: STABLE specs must declare direct and transitive PROVISIONAL/OPEN boundaries."""
    spec_files = sorted(glob.glob(os.path.join(base_dir, "specs", "*.yaml")))
    by_id = {}
    for sf in spec_files:
        data = yaml.safe_load(open(sf, encoding="utf-8"))
        by_id[data["concept_id"]] = data

    def transitive_deps(start: str) -> set[str]:
        seen, stack = set(), list(by_id.get(start, {}).get("dependencies", []))
        while stack:
            cur = stack.pop()
            if cur in seen or cur == start:
                continue
            seen.add(cur)
            stack.extend(by_id.get(cur, {}).get("dependencies", []))
        return seen

    violations = []
    for cid, data in by_id.items():
        if data.get("status") != "STABLE":
            continue
        boundaries = set(data.get("dependency_boundary", []))
        for dep in sorted(transitive_deps(cid)):
            dep_status = by_id.get(dep, {}).get("status")
            if dep_status in ("PROVISIONAL", "OPEN") and dep not in boundaries:
                violations.append((cid, dep, dep_status))
    assert not violations, f"Ma.3 transitive spec violations (STABLE -> PROVISIONAL/OPEN): {violations}"


def test_key_terms_have_glossary_entries(base_dir):
    """Core named concepts/protocols must have a glossary entry in GLOSSARY.md."""
    glossary_text = open(os.path.join(base_dir, "GLOSSARY.md"), encoding="utf-8").read()
    terms = {t.lower() for t in re.findall(r"^#### \* (.+)$", glossary_text, flags=re.M)}
    required = [
        "Self-Annotation",
        "Maintenance Covenant",
        "Null-Effect Equivalence Axiom",
        "Epistemic Termination",
    ]
    missing = [r for r in required if not any(r.lower() in t for t in terms)]
    assert not missing, f"Missing glossary entries: {missing}"


def test_no_tail_duplication(base_dir):
    """D-01: No line may end with a fragment repeating the suffix of the preceding word."""
    pat = re.compile(r"([a-zA-Z]{4,}\.)([a-zA-Z]{3,}\.)$")
    targets = sorted(glob.glob(os.path.join(base_dir, "src", "*.md"))) + [
        os.path.join(base_dir, p)
        for p in ("GLOSSARY.md", "METHODOLOGY.md", "ARCHITECTURE.md", "REFINEMENT.md", "README.md")
    ]
    from _gmrti_common import list_monolithic_files

    targets.extend(os.path.join(base_dir, f) for f in list_monolithic_files(base_dir))
    hits = []
    for path in targets:
        for lineno, line in enumerate(open(path, encoding="utf-8"), 1):
            s = line.strip()
            m = pat.search(s)
            if m and m.group(1).lower().endswith(m.group(2).lower()):
                hits.append((os.path.relpath(path, base_dir), lineno, s[-40:]))
    assert not hits, f"Tail-duplication corruption detected: {hits}"


def test_latex_balance_and_integrity(base_dir):
    """D-02: Display ($$) and inline ($) math delimiters must be balanced."""
    from _gmrti_common import CodeFenceTracker, list_monolithic_files

    targets = (
        sorted(glob.glob(os.path.join(base_dir, "src", "*.md")))
        + [os.path.join(base_dir, "GLOSSARY.md")]
        + [os.path.join(base_dir, f) for f in list_monolithic_files(base_dir)]
    )
    errors = []
    for path in targets:
        tracker = CodeFenceTracker()
        non_code_lines = []
        for ln in open(path, encoding="utf-8").read().splitlines():
            is_f, in_f = tracker.step(ln)
            if not is_f and not in_f:
                non_code_lines.append(ln)
        text = "\n".join(non_code_lines)
        # Strip inline code and escaped \$
        text = re.sub(r"`[^`]+`", "", text)
        text = text.replace(r"\$", "")
        display_count = text.count("$$")
        if display_count % 2 != 0:
            errors.append((os.path.relpath(path, base_dir), f"Unbalanced $$ ({display_count})"))
        no_display = text.replace("$$", "")
        inline_count = no_display.count("$")
        if inline_count % 2 != 0:
            errors.append((os.path.relpath(path, base_dir), f"Unbalanced $ ({inline_count})"))
    assert not errors, f"LaTeX delimiter errors: {errors}"


def test_no_doubled_status_markers(base_dir):
    """D-03: Status markers must not be duplicated on the same claim."""
    pat = re.compile(
        r"\[(?P<tag>STABLE|PROVISIONAL|OPEN|RECURSIVE)\](?:\]\s*|\s*\.\s*|`\s*`?)\[(?P=tag)\]"
    )
    targets = sorted(glob.glob(os.path.join(base_dir, "src", "*.md"))) + [
        os.path.join(base_dir, p)
        for p in ("GLOSSARY.md", "METHODOLOGY.md", "ARCHITECTURE.md", "REFINEMENT.md")
    ]
    hits = []
    for path in targets:
        for lineno, line in enumerate(open(path, encoding="utf-8"), 1):
            if pat.search(line):
                hits.append((os.path.relpath(path, base_dir), lineno, line.strip()))
    assert not hits, f"Doubled status markers found: {hits}"


def test_glossary_ma3_dependency_invariant(base_dir):
    """D-06: STABLE glossary entries referencing PROVISIONAL/OPEN entries must declare a boundary."""
    text = open(os.path.join(base_dir, "GLOSSARY.md"), encoding="utf-8").read()
    parts = re.split(r"(?=^#### \* )", text, flags=re.M)
    status_by_term = {}
    blocks = {}
    for b in parts[1:]:
        term = b.splitlines()[0][len("#### * "):].strip()
        blocks[term] = b
        m = re.search(r"`\[(STABLE|PROVISIONAL|OPEN)", b)
        if m:
            status_by_term[term] = m.group(1)

    violations = []
    for term, b in blocks.items():
        if status_by_term.get(term) != "STABLE":
            continue
        has_boundary = "provisional dependency boundary" in re.sub(r"\s+", " ", b)
        if has_boundary:
            continue
        for ref in re.findall(r"\[\[([^\]|]+)(?:\|[^\]]+)?\]\]", b):
            ref_clean = re.sub(r"\s+", " ", ref).strip()
            if status_by_term.get(ref_clean) in ("PROVISIONAL", "OPEN"):
                violations.append((term, ref_clean, status_by_term[ref_clean]))
    assert not violations, f"Ma.3 glossary violations: {violations}"


def test_allegory_blocks_have_route_witness(base_dir):
    """D-36: Every [ALLEGORY: ...] block in src/ must declare a Route: witness line."""
    missing = []
    for name, text in _read_all_src(base_dir).items():
        lines = text.splitlines()
        for idx, line in enumerate(lines):
            if "[ALLEGORY:" in line:
                window = "\n".join(lines[idx : idx + 5])
                if "Route:" not in window:
                    missing.append(f"{name}:{idx + 1}")
    assert not missing, f"Allegory blocks missing Route: witness: {missing}"


def test_mirror_probe_answer_positions_varied(base_dir):
    """D-30: Mirror probe correct-answer positions must not all sit at one index."""
    positions = []
    for text in _read_all_src(base_dir).values():
        lines = text.splitlines()
        in_probe = False
        opt_idx = 0
        for line in lines:
            if line.strip().startswith("```mirror probe"):
                in_probe = True
                opt_idx = 0
            elif in_probe and line.strip() == "```":
                in_probe = False
            elif in_probe and line.lstrip().startswith(("[ ] ", "[x] ")):
                if line.lstrip().startswith("[x] "):
                    positions.append(opt_idx)
                opt_idx += 1
    assert len(positions) >= 3, f"Expected >= 3 mirror probes, found {len(positions)}"
    assert len(set(positions)) >= 2, (
        f"All mirror probe answers share position {positions[0]}: {positions}"
    )

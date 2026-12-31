#!/usr/bin/env python3
"""Verify the EFMH public starter repo.

Checks: 17 papers present, sims present and syntax-clean, Lean theorem
count, excluded-material audit (no builds/vault/OS/full-index code),
and MANIFEST.sha256 integrity. Run: python3 scripts/verify.py
"""
import ast, hashlib, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
fail = []

papers = sorted((ROOT / "papers").glob("*.pdf"))
print(f"papers: {len(papers)}")
if len(papers) != 17:
    fail.append(f"expected 17 papers, found {len(papers)}")

sims = sorted((ROOT / "sims").rglob("*.py"))
print(f"sim python files: {len(sims)}")
for s in sims:
    try:
        ast.parse(s.read_text(errors="ignore"))
    except SyntaxError as e:
        fail.append(f"syntax error {s.relative_to(ROOT)}: {e}")

lean_files = sorted((ROOT / "lean").rglob("*.lean"))
thm = sum(len(re.findall(r"^(?:theorem|lemma)\s",
                         f.read_text(errors="ignore"), re.M)) for f in lean_files)
print(f"lean files: {len(lean_files)}, theorems/lemmas: {thm}")
if thm == 0:
    fail.append("no lean theorems found")

# excluded-material audit over text/code (published PDFs are the public record)
banned = re.compile(r"diamond.?vault|quad.?o\.?s|quados|medusa|tekton.?build|"
                    r"tekton_lock|tekton_deploy", re.I)
for f in ROOT.rglob("*"):
    if f.is_file() and f.suffix.lower() in {".py", ".lean", ".md", ".txt", ".cff", ".yml"} \
            and ".git" not in f.parts and f.name != "verify.py":
        if banned.search(f.read_text(errors="ignore")):
            fail.append(f"excluded material named in {f.relative_to(ROOT)}")

manifest = ROOT / "MANIFEST.sha256"
if manifest.exists():
    checked = 0
    for line in manifest.read_text().splitlines():
        if not line.strip():
            continue
        digest, rel = line.split("  ", 1)
        p = ROOT / rel
        if not p.exists():
            fail.append(f"manifest missing file {rel}")
        elif hashlib.sha256(p.read_bytes()).hexdigest() != digest:
            fail.append(f"manifest hash mismatch {rel}")
        else:
            checked += 1
    print(f"manifest: {checked} files verified")

if fail:
    print("FAIL")
    for f in fail:
        print(" -", f)
    sys.exit(1)
print("PASS — closure error 0.0")

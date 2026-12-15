"""Audit the exact public theorem inventory after the package preflight."""
from pathlib import Path
import re
import subprocess
import tempfile

names = {
    "Papers.postprint_pp_0015." + name
    for name in ("first_witness", "second_witness", "classify",
                 "endpoint_lower_bound", "endpoint_attained")
}
allowed = {"propext", "Classical.choice", "Quot.sound"}
with tempfile.TemporaryDirectory(prefix="postprint-axioms-") as tmp:
    path = Path(tmp) / "Audit.lean"
    path.write_text("import Papers.postprint_pp_0015.Main\n" +
                    "".join("#print axioms " + name + "\n" for name in sorted(names)))
    result = subprocess.run(["lake", "env", "lean", str(path)],
                            text=True, capture_output=True, check=True)
    print(result.stdout, end="")
    print(result.stderr, end="")
    records = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",
                         result.stdout + result.stderr, re.S)
    records += [(name, "") for name in re.findall(
        r"'([^']+)' does not depend on any axioms", result.stdout + result.stderr)]
    assert len(records) == len(names) and {name for name, _ in records} == names, records
    for name, raw in records:
        used = {item.strip() for item in raw.split(",") if item.strip()}
        assert used <= allowed, (name, used - allowed)
print("PASS: all five named exports; standard axioms only")

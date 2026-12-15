"""The single programmed pass. Requires the successful control checkpoint."""
from pathlib import Path
from hashlib import sha256
from json import loads

from ring import finish, save_json, start
from mechanism import build, contrasts
from histories import report
from evidence import rows, expand, check_tables


def main():
    t0 = start(65)
    controls = {
        "ring.py": "d11d47853f243dc422ae559028d193971e1602fa7eddfc60d154f78255f95c86",
        "controls.py": "6370940ae934183b2a237b71ab5c67ec7d0962907b12a7aa5e86fcbbd2075b60",
        "controls.json": "de898658c5384e948c3161c75b9a7330d1fac98afd2b01b9115d7a75871c6222",
        "control-traces.tsv": "b1f7c25c180a2c42f2cc24d7368903d278343ad513abcd3cf1f7052fccdc437f",
    }
    for name, digest in controls.items():
        assert sha256(Path(name).read_bytes()).hexdigest() == digest
    control = loads(Path("controls.json").read_bytes())
    assert control["controls"] == "PASS" and control["count"] == 12
    outputs = []
    auto, cubes, edits, audit = build(outputs)
    assert audit["histories"] + control["count"] == 2572
    audit["packed_checked"] = sum(1 for path in outputs for row in rows(path)
                                 if expand(row).name == row["id"])
    assert audit["packed_checked"] == 2560
    comparison = contrasts(auto, cubes, edits, outputs)
    balance = report(auto, outputs)
    audit["law_checks"] = check_tables()
    assert audit["law_checks"] == 192 * (19 * 5 + 9)
    audit["sha256"] = {p: sha256(Path(p).read_bytes()).hexdigest() for p in outputs}
    outputs.append(save_json("decisions.json", dict(audit=audit, contrast=comparison, laws=balance)))
    finish(t0, outputs)


if __name__ == "__main__":
    main()

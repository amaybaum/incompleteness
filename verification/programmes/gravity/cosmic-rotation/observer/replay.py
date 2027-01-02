"""Run with python3 -I -B replay.py in this directory."""
import json
from pathlib import Path
from importlib.util import spec_from_file_location, module_from_spec


def run(name):
    spec = spec_from_file_location(name, Path(__file__).with_name(name+'.py'))
    mod = module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.run()


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print(json.dumps({k:run(k) for k in ('clock','framing','precision','export')},
                     sort_keys=True, indent=2))

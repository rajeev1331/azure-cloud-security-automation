import json, sys

def check(path):
    with open(path) as f:
        plan = json.load(f)

    resources = plan["planned_values"]["root_module"]["resources"]

    target = next(r for r in resources
                  if r["address"] == "terraform_data.storage")

    settings = target["values"]["input"]

    return (settings.get("public_access") is False
            and settings.get("encryption") is True)

try:
    passed = check(sys.argv[1])

except (OSError, ValueError, KeyError, TypeError,
        StopIteration, IndexError, AttributeError):
    passed = False

print("PASS" if passed else "FAIL")

sys.exit(0 if passed else 1)
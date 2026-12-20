import sys


def increment_version(version):
    if version == "":
        return "v0.0.0"
    version_without_v = version.strip("v")
    numeric_version = int("".join(version_without_v.split(".")))
    next_numeric_version = numeric_version + 1
    major = int(next_numeric_version / 100)
    minor = int((next_numeric_version / 10) % 10)
    patch = int(next_numeric_version % 10)
    next_numeric_version_with_v = f"v{major}.{minor}.{patch}"
    return next_numeric_version_with_v


def main(version):
    print(increment_version(version))


if __name__ == "__main__":
    if len(sys.argv) > 1:
        main(sys.argv[1])
    else:
        main("")

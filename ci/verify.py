"""Verify the exact contents of the dependency directories."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parents[1]
directories = ['include', 'lib', 'notices', 'reference']
expected = {}
for line in (root / "files.sha256").read_text(encoding="ascii").splitlines():
    digest, name = line.split("  ", 1)
    expected[name] = digest

actual = {}
for directory in directories:
    for path in (root / directory).rglob("*"):
        if path.is_file():
            actual[path.relative_to(root).as_posix()] = sha256(path.read_bytes()).hexdigest()

if not expected or actual != expected:
    for name in sorted(actual.keys() | expected.keys()):
        if actual.get(name) != expected.get(name):
            print("Unexpected, missing or changed file:", name)
    raise SystemExit("Dependency verification failed")
print(f"Verified {len(actual)} dependency files.")

# Validate the MacBinary header and both fork boundaries without loading the libraries.
from binascii import crc_hqx

for path in (root / "lib/rave/1998-10/mac-ppc").glob("*.bin"):
    data = path.read_bytes()
    data_size = int.from_bytes(data[83:87], "big")
    resource_size = int.from_bytes(data[87:91], "big")
    resource_start = 128 + ((data_size + 127) // 128) * 128
    if (crc_hqx(data[:124], 0) != int.from_bytes(data[124:126], "big")
            or data[128:140] != b"Joy!peffpwpc"
            or not data_size or not resource_size
            or resource_start + resource_size > len(data)):
        raise SystemExit(f"Invalid PowerPC MacBinary library: {path.name}")

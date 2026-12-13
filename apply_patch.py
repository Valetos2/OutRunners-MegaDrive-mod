"""Apply the public IPS to the Japanese OutRunners ROM with SHA-256 checks."""
import argparse
import hashlib
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("original", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()
rom = bytearray(args.original.read_bytes())
if hashlib.sha256(rom).hexdigest() != "1879ba5d9497a609c38ba8b0798d2c4f7a52408d9646427cf26107ed4648907d":
    parser.error("Expected the unmodified Japanese ROM, CRC32 E164A09F")
patch = Path(__file__).with_name("OutRunners_Fullscreen_JP.ips").read_bytes()
if hashlib.sha256(patch).hexdigest() != "3deb9a569b77a15228938e61a0937e204235d10330d602dbd60b24c3c2896ba8":
    parser.error("Incorrect IPS file")
# This IPS uses only literal records.
pos = 5
while patch[pos:pos+3] != b"EOF":
    offset = int.from_bytes(patch[pos:pos+3], "big")
    size = int.from_bytes(patch[pos+3:pos+5], "big")
    pos += 5
    rom[offset:offset+size] = patch[pos:pos+size]
    pos += size
if hashlib.sha256(rom).hexdigest() != "b659039411eeca69659a79523140b2c250dd2f6b69a1b4e3a12a63658e17ea02":
    parser.error("Output verification failed")
if args.output.exists():
    parser.error("Choose a new output file")
with args.output.open("xb") as out:
    out.write(rom)
print("Verified OutRunners Fullscreen, CRC32 6B6E17B7")

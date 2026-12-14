"""Compare bit orders on raw, unsigned, byte-wide YM2612 register $2A writes.

Usage: python check_dac.py original.raw mod.raw
Requires numpy. No ROM or audio data bundled. A smooth signal is not proof
of correct decoding. Compare different sounds and inspect the driver too.
"""
import itertools
import sys
import numpy as np


def score(samples):
    if len(samples) < 3 or samples.min() == samples.max():
        raise ValueError("Need at least three samples and nonzero variance")
    bits = np.unpackbits(samples[:, None], axis=1, bitorder="little").astype(float)
    weights = np.array(list(itertools.permutations(2.0 ** np.arange(8))))

    def energy(x):
        return np.einsum("ij,jk,ik->i", weights, (x.T @ x) / len(x), weights)

    roughness = energy(np.diff(bits, axis=0)) / energy(bits - bits.mean(axis=0))
    swapped = np.where((weights == weights[0, [7, 1, 2, 3, 4, 5, 6, 0]]).all(1))[0][0]
    best = roughness.argmin()
    return dict(n=len(samples), original=float(roughness[0]),
                swap_0_7=float(roughness[swapped]), minimum=float(roughness[best]),
                best_dest_bits=np.log2(weights[best]).astype(int).tolist())


if __name__ == "__main__":
    for filename in sys.argv[1:]:
        print(filename, score(np.fromfile(filename, np.uint8)))

#!/usr/bin/env python3
"""Check historical Cartesian positions against the DH model, not hardware feedback."""
import csv
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "original_trajectory.csv"


def transforms(q):
    """Cumulative transforms from the original DH parameter table (m, rad)."""
    q = np.asarray(q, dtype=float).reshape(4)
    d = (-0.0759, 0, -0.14056, 0.01278)
    a = (0, 0, 0, 0.1511)
    alpha = (-np.pi / 2, np.pi / 2, np.pi / 2, 0)
    offset = np.array([0, -np.pi / 2, -np.pi / 2, -np.pi / 2])
    frames = [np.eye(4)]
    for theta, z, length, twist in zip(q + offset, d, a, alpha):
        c, s = np.cos(theta), np.sin(theta)
        ca, sa = np.cos(twist), np.sin(twist)
        transform = np.array([
            [c, -s * ca, s * sa, length * c],
            [s, c * ca, -c * sa, length * s],
            [0, sa, ca, z],
            [0, 0, 0, 1],
        ])
        frames.append(frames[-1] @ transform)
    return frames


def forward_position(q):
    return transforms(q)[-1][:3, 3]


def jacobian(q):
    frames = transforms(q)
    end = frames[-1][:3, 3]
    return np.column_stack([
        np.r_[np.cross(frame[:3, 2], end - frame[:3, 3]), frame[:3, 2]]
        for frame in frames[:-1]
    ])


def load_archive(path=DATA):
    with open(path, newline="", encoding="utf-8") as file:
        rows = list(csv.DictReader(file))
    segments = np.array([int(row["segment"]) for row in rows])
    target = np.array([[float(row[f"{a}_m"]) for a in "xyz"] for row in rows])
    q = np.deg2rad([[float(row[f"q{i}_deg"]) for i in range(1, 5)] for row in rows])
    actual = np.array([forward_position(point) for point in q])
    return segments, target, actual


def main():
    segments, target, actual = load_archive()
    error = np.linalg.norm(actual - target, axis=1)
    print("Numerical consistency check (not measured hardware accuracy)")
    for seg in (1, 2, 3):
        data = error[segments == seg]
        print(f"Segment {seg}: {len(data)} samples; RMS {1e3*np.sqrt(np.mean(data**2)):.3f} mm; max {1e3*max(data):.3f} mm")
    print(f"Total: {len(error)} samples; RMS {1e3*np.sqrt(np.mean(error**2)):.3f} mm; max {1e3*max(error):.3f} mm")
    if len(error) != 113 or max(error) >= 2e-4:
        raise SystemExit("Unexpected historical data or model discrepancy.")


if __name__ == "__main__":
    main()

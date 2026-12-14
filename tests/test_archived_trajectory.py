import unittest
import numpy as np
from tools.validate_archived_trajectory import forward_position, jacobian, load_archive, transforms


class ArchiveTests(unittest.TestCase):
    def test_zero_pose(self):
        np.testing.assert_allclose(forward_position(np.zeros(4)), [.29166, 0, -.08868], atol=1e-12)

    def test_rigid_transform(self):
        pose = transforms([.3, -.25, .6, .8])[-1]
        rotation = pose[:3, :3]
        np.testing.assert_allclose(rotation.T @ rotation, np.eye(3), atol=1e-12)
        self.assertAlmostEqual(np.linalg.det(rotation), 1.0, places=12)

    def test_jacobian_finite_difference(self):
        q = np.array([.3, -.2, .9, .7])
        step = 1e-6
        numeric = np.column_stack([
            (forward_position(q + dq) - forward_position(q - dq)) / (2 * step)
            for dq in step * np.eye(4)
        ])
        np.testing.assert_allclose(jacobian(q)[:3, :], numeric, atol=1e-9)

    def test_all_archived_samples(self):
        segments, target, actual = load_archive()
        self.assertEqual([sum(segments == i) for i in (1, 2, 3)], [51, 31, 31])
        self.assertLess(float(np.max(np.linalg.norm(actual - target, axis=1))), 2e-4)


if __name__ == "__main__":
    unittest.main()

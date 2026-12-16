import unittest
from update import PUBLISHER, formula


class TestRelease(unittest.TestCase):
    def test_formula(self):
        name = "ibex_cli-1.2.3-py3-none-any.whl"
        wheel = dict(
            filename=name,
            yanked=False,
            url="https://files.pythonhosted.org/packages/a/b/" + name,
            digests={"sha256": "f" * 64},
        )
        data = dict(info=dict(version="1.2.3"), urls=[wheel])

        def metadata(publisher):
            return lambda _: dict(
                attestation_bundles=[dict(publisher=publisher, attestations=[{}])]
            )

        self.assertIn(name, formula(data, metadata(PUBLISHER)))
        with self.assertRaises(ValueError):
            formula(data, metadata(PUBLISHER | dict(repository="other/repo")))
        wheel["yanked"] = True
        with self.assertRaises(ValueError):
            formula(data, metadata(PUBLISHER))
        data["info"]["version"] = "1.2.3a1"
        self.assertIsNone(formula(data))

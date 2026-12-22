"""Zakres celu Lean EtapA (Refs #106)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import gen_etap_a as G  # noqa: E402


def test_importy_w_kolejnosci_i_brakujace():
    mod, brak = G.importy(["DU/2020/10", "DU/2020/9", "DU/1999/1"], {"DU_2020_9", "DU_2020_10"}, {"DU_2020_9"})
    assert mod == ["PlLaw.Acts.DU_2020_9", "PlLaw.ExtActs.DU_2020_9", "PlLaw.Acts.DU_2020_10"] and brak == ["DU/1999/1"]

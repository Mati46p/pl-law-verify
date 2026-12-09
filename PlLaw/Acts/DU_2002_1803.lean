import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1803: Ustawa z dnia 4 grudnia 2002 r. zmieniająca ustawę o podatku od towarów i usług oraz o podatku akcyzowym, ustawę o oznaczaniu wyrobów znakami skarbowymi akcyzy oraz ustawę - Kodeks karny skarbowy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2002_1803
open PlLaw

def act : Act where
  eli := "DU/2002/1803"
  title := "Ustawa z dnia 4 grudnia 2002 r. zmieniająca ustawę o podatku od towarów i usług oraz o podatku akcyzowym, ustawę o oznaczaniu wyrobów znakami skarbowymi akcyzy oraz ustawę - Kodeks karny skarbowy."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 9", "art. 14 ust. 7a", "art. 21", "art. 32", "art. 32a", "art. 35", "art. 35a", "art. 40a ust. 1", "art. 50", "art. 51 ust. 3", "art. 54 ust. 1", "art. 1 ust. 1", "art. 26", "art. 62 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩]
  refs := [⟨1, 23⟩, ⟨4, 25⟩, ⟨23, 0⟩, ⟨25, 0⟩, ⟨25, 0⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨8, 27⟩, ⟨9, 28⟩, ⟨10, 29⟩, ⟨11, 30⟩, ⟨11, 31⟩, ⟨12, 32⟩, ⟨12, 33⟩, ⟨13, 34⟩, ⟨14, 35⟩, ⟨17, 36⟩, ⟨18, 37⟩, ⟨20, 38⟩, ⟨21, 39⟩, ⟨22, 40⟩]
-- usterka: art. 1 pkt 3 -> art. 9
-- usterka: art. 1 pkt 4 -> art. 14 ust. 7a
-- usterka: art. 1 pkt 5 -> art. 21
-- usterka: art. 1 pkt 6 -> art. 32
-- usterka: art. 1 pkt 6 -> art. 32a
-- usterka: art. 1 pkt 7 -> art. 35
-- usterka: art. 1 pkt 7 -> art. 35a
-- usterka: art. 1 pkt 8 -> art. 40a ust. 1
-- usterka: art. 1 pkt 9 -> art. 50
-- usterka: art. 1 pkt 10 -> art. 51 ust. 3
-- usterka: art. 1 pkt 11 -> art. 54 ust. 1
-- usterka: art. 2 pkt 1 -> art. 1 ust. 1
-- usterka: art. 2 pkt 2 -> art. 26
-- usterka: art. 3 -> art. 62 § 3

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2002_1803

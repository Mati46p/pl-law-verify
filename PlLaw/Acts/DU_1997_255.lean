import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/255: Ustawa z dnia 21 lutego 1997 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie niektórych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_255
open PlLaw

def act : Act where
  eli := "DU/1997/255"
  title := "Ustawa z dnia 21 lutego 1997 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie niektórych ustaw."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 2", "art. 3", "art. 4", "art. 4 lit. a", "art. 4 lit. b", "art. 4 lit. c", "art. 5", "art. 5 ust. 3", "art. 6", "art. 7 ust. 3", "art. 10", "art. 10a", "art. 10b", "art. 11", "art. 12", "art. 8", "art. 7", "art. 57"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .art⟩]
  refs := [⟨1, 15⟩, ⟨6, 16⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨7, 21⟩, ⟨8, 22⟩, ⟨9, 23⟩, ⟨10, 24⟩, ⟨11, 24⟩, ⟨11, 25⟩, ⟨11, 26⟩, ⟨12, 27⟩, ⟨13, 28⟩, ⟨14, 29⟩, ⟨15, 30⟩, ⟨16, 31⟩]
-- usterka: art. 1 pkt 3 -> art. 5 ust. 3
-- usterka: art. 1 pkt 4 -> art. 6
-- usterka: art. 1 pkt 5 -> art. 7 ust. 3
-- usterka: art. 1 pkt 6 -> art. 10
-- usterka: art. 1 pkt 7 -> art. 10
-- usterka: art. 1 pkt 7 -> art. 10a
-- usterka: art. 1 pkt 7 -> art. 10b (z: art. 10a i 10b)
-- usterka: art. 1 pkt 8 -> art. 11
-- usterka: art. 1 pkt 9 -> art. 12
-- usterka: art. 2 -> art. 8
-- usterka: art. 3 -> art. 7
-- usterka: art. 4 -> art. 57

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1997_255

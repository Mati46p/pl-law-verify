import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/2785: Ustawa z dnia 22 grudnia 2004 r. o zmianie ustawy o utworzeniu Polskiej Agencji Rozwoju Przedsiębiorczości oraz ustawy o poręczeniach i gwarancjach udzielanych przez Skarb Państwa oraz niektóre osoby prawne (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_2785
open PlLaw

def act : Act where
  eli := "DU/2004/2785"
  title := "Ustawa z dnia 22 grudnia 2004 r. o zmianie ustawy o utworzeniu Polskiej Agencji Rozwoju Przedsiębiorczości oraz ustawy o poręczeniach i gwarancjach udzielanych przez Skarb Państwa oraz niektóre osoby prawne"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 3", "art. 4", "art. 6", "art. 6a ust. 2", "art. 6b", "art. 7", "art. 35", "art. 36", "art. 38"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩]
  refs := [⟨1, 16⟩, ⟨11, 10⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨2, 17⟩, ⟨3, 18⟩, ⟨6, 19⟩, ⟨7, 20⟩, ⟨12, 21⟩, ⟨13, 22⟩, ⟨14, 23⟩, ⟨15, 24⟩]
-- usterka: art. 1 pkt 2 -> art. 4
-- usterka: art. 1 pkt 3 -> art. 6
-- usterka: art. 1 pkt 4 -> art. 6a ust. 2
-- usterka: art. 1 pkt 5 -> art. 6b
-- usterka: art. 2 pkt 2 -> art. 7
-- usterka: art. 2 pkt 3 -> art. 35
-- usterka: art. 2 pkt 4 -> art. 36
-- usterka: art. 2 pkt 5 -> art. 38

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2004_2785

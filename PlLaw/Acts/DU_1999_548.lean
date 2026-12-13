import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1999/548: Ustawa z dnia 7 maja 1999 r. o odpowiedzialności majątkowej funkcjonariuszy Policji, Straży Granicznej, Straży Marszałkowskiej, Służby Celno-Skarbowej, Służby Ochrony Państwa, Państwowej Straży Pożarnej, Służby Więziennej, Agencji Bezpieczeństwa Wewnętrznego, Agencji Wywiadu, Służby Kontrwywiadu Wojskowego, Służby Wywiadu Wojskowego i Centralnego Biura Antykorupcyjnego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2018-11-29), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1999_548
open PlLaw

def act : Act where
  eli := "DU/1999/548"
  title := "Ustawa z dnia 7 maja 1999 r. o odpowiedzialności majątkowej funkcjonariuszy Policji, Straży Granicznej, Straży Marszałkowskiej, Służby Celno-Skarbowej, Służby Ochrony Państwa, Państwowej Straży Pożarnej, Służby Więziennej, Agencji Bezpieczeństwa Wewnętrznego, Agencji Wywiadu, Służby Kontrwywiadu Wojskowego, Służby Wywiadu Wojskowego i Centralnego Biura Antykorupcyjnego"
  addrs := #["art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 4 pkt 1", "art. 11 ust. 4 pkt 2", "art. 11 ust. 4 pkt 3", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 3", "art. 13 ust. 2 pkt 3 lit. a", "art. 13 ust. 2 pkt 3 lit. b", "art. 13 ust. 2 pkt 3 lit. c", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 1"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩]
  refs := [⟨18, 0⟩, ⟨29, 2⟩, ⟨29, 9⟩, ⟨34, 10⟩, ⟨29, 13⟩, ⟨22, 17⟩, ⟨29, 17⟩, ⟨29, 21⟩, ⟨42, 37⟩, ⟨43, 39⟩]
  repealed := []
  artNums := [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 54⟩, ⟨1, 54⟩, ⟨3, 54⟩, ⟨8, 54⟩, ⟨10, 54⟩, ⟨20, 54⟩, ⟨31, 54⟩, ⟨32, 54⟩, ⟨39, 54⟩, ⟨40, 54⟩]
-- usterka: art. 2 -> art. 1 ust. 1
-- usterka: art. 3 -> art. 1 ust. 1
-- usterka: art. 4 pkt 1 -> art. 1 ust. 1
-- usterka: art. 6 ust. 2 -> art. 1 ust. 1
-- usterka: art. 7 ust. 1 -> art. 1 ust. 1
-- usterka: art. 10 ust. 3 -> art. 1 ust. 1
-- usterka: art. 13 ust. 1 -> art. 1 ust. 1
-- usterka: art. 13 ust. 2 -> art. 1 ust. 1
-- usterka: art. 13 ust. 3 -> art. 1 ust. 1
-- usterka: art. 13 ust. 4 -> art. 1 ust. 1

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1999_548

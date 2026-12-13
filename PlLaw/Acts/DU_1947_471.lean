import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1947/471: Rozporządzenie Ministrów: Rolnictwa i Reform Rolnych, Ziem Odzyskanych oraz Administracji Publicznej z dnia 22 listopada 1947 r. wydane w porozumieniu z Ministrami Obrony Narodowej i Skarbu w sprawie norm obszarowych, szacunku, odliczenia od ceny na rzecz osadników wojskowych oraz spłaty należności za gospodarstwa, nadane na podstawie dekretu z dnia 6 września 1946 r. o ustroju rolnym i osadnictwie na obszarze Ziem Odzyskanych i b. Wolnego Miasta Gdańska. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1947_471
open PlLaw

def act : Act where
  eli := "DU/1947/471"
  title := "Rozporządzenie Ministrów: Rolnictwa i Reform Rolnych, Ziem Odzyskanych oraz Administracji Publicznej z dnia 22 listopada 1947 r. wydane w porozumieniu z Ministrami Obrony Narodowej i Skarbu w sprawie norm obszarowych, szacunku, odliczenia od ceny na rzecz osadników wojskowych oraz spłaty należności za gospodarstwa, nadane na podstawie dekretu z dnia 6 września 1946 r. o ustroju rolnym i osadnictwie na obszarze Ziem Odzyskanych i b. Wolnego Miasta Gdańska."
  addrs := #["pkt 1", "pkt 2", "pkt 3", "ust. 1", "ust. 10", "ust. 12", "ust. 15", "ust. 2", "ust. 20", "ust. 21", "ust. 22", "ust. 22 pkt 5", "ust. 22 pkt 6", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 10", "ust. 23 pkt 11", "ust. 23 pkt 12", "ust. 23 pkt 2", "ust. 23 pkt 28", "ust. 23 pkt 29", "ust. 23 pkt 3", "ust. 23 pkt 30", "ust. 23 pkt 31", "ust. 23 pkt 32", "ust. 23 pkt 33", "ust. 23 pkt 34", "ust. 23 pkt 36", "ust. 23 pkt 37", "ust. 23 pkt 38", "ust. 23 pkt 39", "ust. 23 pkt 4", "ust. 23 pkt 40", "ust. 23 pkt 41", "ust. 23 pkt 42", "ust. 23 pkt 43", "ust. 23 pkt 44", "ust. 23 pkt 46", "ust. 23 pkt 47", "ust. 23 pkt 48", "ust. 23 pkt 49", "ust. 23 pkt 4s", "ust. 23 pkt 5", "ust. 23 pkt 50", "ust. 23 pkt 6", "ust. 23 pkt 7", "ust. 23 pkt 8", "ust. 23 pkt 9", "ust. 25", "ust. 26", "ust. 27", "ust. 3", "ust. 4", "ust. 9", "art. 9", "art. 10", "art. 11", "art. 18"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨51, 54⟩, ⟨51, 54⟩, ⟨51, 54⟩, ⟨51, 54⟩, ⟨7, 54⟩, ⟨7, 55⟩, ⟨7, 56⟩, ⟨49, 57⟩]
-- usterka: ust. 3 -> art. 9
-- usterka: ust. 3 -> art. 9
-- usterka: ust. 3 -> art. 9
-- usterka: ust. 3 -> art. 9
-- usterka: ust. 2 -> art. 9
-- usterka: ust. 2 -> art. 10 (z: art. 9, 10 i 11)
-- usterka: ust. 2 -> art. 11 (z: art. 9, 10 i 11)
-- usterka: ust. 26 -> art. 18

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

end PlLaw.Acts.DU_1947_471

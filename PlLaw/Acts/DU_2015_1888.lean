import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1888: Ustawa z dnia 11 września 2015 r. o zmianie ustawy o grupach producentów rolnych i ich związkach oraz o zmianie innych ustaw oraz ustawy o wspieraniu rozwoju obszarów wiejskich z udziałem środków Europejskiego Funduszu Rolnego na rzecz Rozwoju Obszarów Wiejskich w ramach Programu Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2015_1888
open PlLaw

def act : Act where
  eli := "DU/2015/1888"
  title := "Ustawa z dnia 11 września 2015 r. o zmianie ustawy o grupach producentów rolnych i ich związkach oraz o zmianie innych ustaw oraz ustawy o wspieraniu rozwoju obszarów wiejskich z udziałem środków Europejskiego Funduszu Rolnego na rzecz Rozwoju Obszarów Wiejskich w ramach Programu Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 2", "art. 2 ust. 2 pkt 2", "art. 2 ust. 2 pkt 2 lit. a", "art. 2 ust. 2 pkt 2 lit. b", "art. 2 ust. 2 pkt 3", "art. 2 ust. 2 pkt 3 lit. a", "art. 2 ust. 2 pkt 3 lit. b", "art. 2 ust. 2 pkt 3 lit. c", "art. 2 ust. 2 pkt 4", "art. 2 ust. 2 pkt 5", "art. 2 ust. 2 pkt 5 lit. a", "art. 2 ust. 2 pkt 5 lit. b", "art. 2 ust. 2 pkt 6", "art. 2 ust. 2 pkt 7", "art. 2 ust. 2 pkt 7 lit. a", "art. 2 ust. 2 pkt 7 lit. b", "art. 2 ust. 2 pkt 8", "art. 2 ust. 2 pkt 8 lit. a", "art. 2 ust. 2 pkt 8 lit. b", "art. 2 ust. 2 pkt 8 lit. c", "art. 2 ust. 2 pkt 8 lit. d", "art. 2 ust. 2 pkt 8 lit. e", "art. 2 ust. 2 pkt 9", "art. 2 ust. 2 pkt 9 lit. a", "art. 2 ust. 2 pkt 9 lit. b", "art. 2 ust. 2 pkt 9 lit. c", "art. 2 ust. 2 pkt 9 lit. d", "art. 2 ust. 2 pkt 10", "art. 2 ust. 2 pkt 11", "art. 2 ust. 2 pkt 11 lit. a", "art. 2 ust. 2 pkt 11 lit. b", "art. 2 ust. 2 pkt 11 lit. c", "art. 2 ust. 2 pkt 11 lit. d", "art. 2 ust. 2 pkt 11 lit. e", "art. 2 ust. 2 pkt 12", "art. 2 ust. 2 pkt 13", "art. 2 ust. 2 pkt 13 lit. a", "art. 2 ust. 2 pkt 13 lit. b", "art. 2 ust. 2 pkt 13 lit. c", "art. 2 ust. 2 pkt 14", "art. 2 ust. 2 pkt 15", "art. 2 ust. 2 pkt 1", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 2 pkt 4", "art. 4 ust. 2 pkt 5", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 3", "art. 4 ust. 3 pkt 3 lit. a", "art. 4 ust. 3 pkt 3 lit. b", "art. 4 ust. 3 pkt 3 lit. c", "art. 4 ust. 3 pkt 3 lit. d", "art. 4 ust. 3 pkt 4", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 5 pkt 1", "art. 4 ust. 5 pkt 2", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 8", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 11 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .pkt⟩]
  refs := [⟨48, 0⟩, ⟨50, 0⟩, ⟨74, 0⟩, ⟨75, 0⟩, ⟨78, 0⟩, ⟨79, 0⟩, ⟨80, 0⟩, ⟨82, 0⟩, ⟨86, 0⟩, ⟨91, 0⟩, ⟨92, 0⟩, ⟨93, 0⟩, ⟨95, 0⟩, ⟨96, 0⟩, ⟨97, 0⟩, ⟨7, 48⟩, ⟨87, 48⟩, ⟨15, 49⟩, ⟨19, 81⟩, ⟨22, 89⟩, ⟨28, 94⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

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

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2015_1888

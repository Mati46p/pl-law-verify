import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/823: Ustawa z dnia 20 maja 2016 r. o zmianie ustawy o publicznej służbie krwi oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_823
open PlLaw

def act : Act where
  eli := "DU/2016/823"
  title := "Ustawa z dnia 20 maja 2016 r. o zmianie ustawy o publicznej służbie krwi oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1a", "art. 1a pkt 1", "art. 1a pkt 1 lit. a", "art. 1a pkt 1 lit. b", "art. 1a pkt 1 lit. c", "art. 1a pkt 2", "art. 1a pkt 3", "art. 1a pkt 3 lit. a", "art. 1a pkt 3 lit. b", "art. 1a pkt 3 lit. c", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 2 lit. a", "art. 3 ust. 2 pkt 2 lit. b", "art. 3 ust. 2 pkt 3", "art. 3 ust. 2 pkt 4", "art. 3 ust. 2 pkt 5", "art. 3 ust. 2 pkt 6", "art. 3 ust. 2 pkt 7", "art. 3 ust. 2 pkt 8", "art. 3 ust. 2 pkt 8 lit. a", "art. 3 ust. 2 pkt 8 lit. b", "art. 3 ust. 2 pkt 8 lit. c", "art. 3 ust. 2 pkt 8 lit. d", "art. 3 ust. 2 pkt 8 lit. e", "art. 3 ust. 2 pkt 8 lit. f", "art. 3 ust. 2 pkt 9", "art. 3 ust. 2 pkt 10", "art. 3 ust. 2 pkt 11", "art. 3 ust. 2 pkt 12", "art. 3 ust. 2 pkt 13", "art. 3 ust. 2 pkt 14", "art. 3 ust. 2 pkt 15", "art. 3 ust. 2 pkt 16", "art. 3 ust. 2 pkt 17", "art. 3 ust. 2 pkt 18", "art. 3 ust. 2 pkt 18 lit. a", "art. 3 ust. 2 pkt 18 lit. b", "art. 3 ust. 2 pkt 18 lit. c", "art. 3 ust. 2 pkt 18 lit. d", "art. 3 ust. 2 pkt 18 lit. e", "art. 3 ust. 2 pkt 18 lit. f", "art. 3 ust. 2 pkt 18 lit. g", "art. 3 ust. 2 pkt 19", "art. 3 ust. 2 pkt 20", "art. 3 ust. 2 pkt 21", "art. 3 ust. 2 pkt 21 lit. a", "art. 3 ust. 2 pkt 21 lit. b", "art. 3 ust. 2 pkt 21 lit. c", "art. 3 ust. 2 pkt 21 lit. d", "art. 3 ust. 2 pkt 22", "art. 3 ust. 2 pkt 23", "art. 3 ust. 2 pkt 24", "art. 3 ust. 2 pkt 25", "art. 3 ust. 2 pkt 26", "art. 3 ust. 2 pkt 27", "art. 3 ust. 2 pkt 28", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 1 lit. a", "art. 3 ust. 2 pkt 1 lit. b", "art. 3 ust. 2 pkt 1 lit. c", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9 ust. 3 pkt 4", "art. 9 ust. 3 pkt 5", "art. 9 ust. 3 pkt 6", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 3", "art. 14 ust. 1 pkt 4", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1a", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16 pkt 5", "art. 16 pkt 6", "art. 16 pkt 7", "art. 16 pkt 8", "art. 16 pkt 9"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .art⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩]
  refs := [⟨70, 0⟩, ⟨71, 0⟩, ⟨73, 0⟩, ⟨78, 0⟩, ⟨78, 0⟩, ⟨79, 0⟩, ⟨79, 0⟩, ⟨80, 0⟩, ⟨91, 0⟩, ⟨98, 0⟩, ⟨99, 0⟩, ⟨109, 0⟩, ⟨110, 0⟩, ⟨110, 0⟩, ⟨112, 0⟩, ⟨113, 12⟩, ⟨16, 66⟩, ⟨24, 100⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120]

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

end PlLaw.Acts.DU_2016_823

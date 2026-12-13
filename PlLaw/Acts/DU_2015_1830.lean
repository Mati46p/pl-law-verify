import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1830: Ustawa z dnia 9 października 2015 r. o zmianie ustawy o terminach zapłaty w transakcjach handlowych, ustawy - Kodeks cywilny oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2015-10-09), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2015_1830
open PlLaw

def act : Act where
  eli := "DU/2015/1830"
  title := "Ustawa z dnia 9 października 2015 r. o zmianie ustawy o terminach zapłaty w transakcjach handlowych, ustawy - Kodeks cywilny oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 1 lit. a", "art. 19 pkt 1 lit. b", "art. 19 pkt 1 lit. c", "art. 19 pkt 2", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 2 lit. a", "art. 29 pkt 2 lit. b", "art. 29 pkt 3", "art. 29 pkt 4", "art. 29 pkt 5", "art. 29 pkt 6", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 34 pkt 3", "art. 35", "art. 36", "art. 37", "art. 38", "art. 38 pkt 1", "art. 38 pkt 1 lit. a", "art. 38 pkt 1 lit. b", "art. 38 pkt 2", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 44", "art. 44 pkt 1", "art. 44 pkt 2", "art. 44 pkt 3", "art. 45", "art. 45 pkt 1", "art. 45 pkt 1 lit. a", "art. 45 pkt 1 lit. b", "art. 45 pkt 1 lit. c", "art. 45 pkt 2", "art. 45 pkt 3", "art. 46", "art. 47", "art. 48", "art. 48 pkt 1", "art. 48 pkt 2", "art. 48 pkt 3", "art. 48 pkt 3 lit. a", "art. 48 pkt 3 lit. b", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 54 pkt 1", "art. 54 pkt 2", "art. 54 pkt 3", "art. 55", "art. 55 ust. 1", "art. 55 ust. 2", "art. 56", "art. 57"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .art⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .art⟩]
  refs := [⟨145, 0⟩, ⟨146, 0⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148]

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

end PlLaw.Acts.DU_2015_1830

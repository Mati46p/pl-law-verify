import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1983/33: Ustawa z dnia 1 lutego 1983 r. o zmianie niektórych przepisów o świadczeniach z ubezpieczenia społecznego i o zaopatrzeniu emerytalnym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 1983-02-01), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1983_33
open PlLaw

def act : Act where
  eli := "DU/1983/33"
  title := "Ustawa z dnia 1 lutego 1983 r. o zmianie niektórych przepisów o świadczeniach z ubezpieczenia społecznego i o zaopatrzeniu emerytalnym."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 1 pkt 5", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 1 pkt 5 lit. a", "art. 2 ust. 1 pkt 5 lit. b", "art. 2 ust. 1 pkt 6", "art. 2 ust. 1 pkt 6 lit. a", "art. 2 ust. 1 pkt 6 lit. b", "art. 2 ust. 1 pkt 7", "art. 2 ust. 1 pkt 8", "art. 2 ust. 1 pkt 9", "art. 2 ust. 1 pkt 10", "art. 2 ust. 1 pkt 11", "art. 2 ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 7 lit. a", "art. 3 pkt 7 lit. b", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 2 lit. a", "art. 4 pkt 2 lit. b", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 4 lit. a", "art. 4 pkt 4 lit. b", "art. 4 pkt 5", "art. 4 pkt 6", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 6", "art. 5 pkt 6 lit. a", "art. 5 pkt 6 lit. b", "art. 5 pkt 7", "art. 5 pkt 8", "art. 5 pkt 9", "art. 5 pkt 10", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 2 lit. c", "art. 6 pkt 3", "art. 6 pkt 4", "art. 6 pkt 5", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 7 lit. a", "art. 6 pkt 7 lit. b", "art. 6 pkt 8", "art. 6 pkt 8 lit. a", "art. 6 pkt 8 lit. b", "art. 6 pkt 9", "art. 6 pkt 10", "art. 6 pkt 11", "art. 6 pkt 12", "art. 6 pkt 13", "art. 6 pkt 14", "art. 6 pkt 14 lit. a", "art. 6 pkt 14 lit. b", "art. 6 pkt 15", "art. 6 pkt 15 lit. a", "art. 6 pkt 15 lit. b", "art. 6 pkt 16", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 3 lit. a", "art. 7 pkt 3 lit. b", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 6", "art. 7 pkt 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 1 lit. a", "art. 8 pkt 1 lit. b", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 3 lit. a", "art. 8 pkt 3 lit. b", "art. 8 pkt 4", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 2 lit. a", "art. 9 pkt 2 lit. b", "art. 9 pkt 3", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 2 lit. a", "art. 11 pkt 2 lit. b", "art. 11 pkt 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 14", "art. 15"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩]
  refs := [⟨133, 1⟩, ⟨134, 10⟩, ⟨134, 28⟩, ⟨134, 44⟩, ⟨134, 55⟩, ⟨134, 70⟩, ⟨134, 98⟩, ⟨135, 109⟩, ⟨135, 118⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1983_33

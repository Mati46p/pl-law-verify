import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/933: Ustawa z dnia 27 maja 2015 r. o zmianie ustawy o recyklingu pojazdów wycofanych z eksploatacji oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2015_933
open PlLaw

def act : Act where
  eli := "DU/2015/933"
  title := "Ustawa z dnia 27 maja 2015 r. o zmianie ustawy o recyklingu pojazdów wycofanych z eksploatacji oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 21 lit. c", "art. 1 pkt 21 lit. d", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 24 lit. a", "art. 1 pkt 24 lit. b", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 2 lit. a", "art. 5 pkt 2 lit. b", "art. 5 pkt 3", "art. 5 pkt 3 lit. a", "art. 5 pkt 3 lit. b", "art. 5 pkt 4", "art. 5 pkt 4 lit. a", "art. 5 pkt 4 lit. b", "art. 5 pkt 4 lit. c", "art. 5 pkt 5", "art. 5 pkt 6", "art. 5 pkt 7", "art. 5 pkt 7 lit. a", "art. 5 pkt 7 lit. b", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 3 lit. a", "art. 7 pkt 3 lit. b", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 5 lit. a", "art. 7 pkt 5 lit. b", "art. 7 pkt 6", "art. 7 pkt 6 lit. a", "art. 7 pkt 6 lit. b", "art. 7 pkt 7", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 1 lit. a", "art. 11 ust. 1 pkt 1 lit. b", "art. 11 ust. 1 pkt 1 lit. c", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 2 pkt 2", "art. 24 ust. 2 pkt 3", "art. 24 ust. 2 pkt 4", "art. 24 ust. 2 pkt 5", "art. 24 ust. 2 pkt 6", "art. 24 ust. 2 pkt 7", "art. 24 ust. 2 pkt 8", "art. 24 ust. 2 pkt 9", "art. 24 ust. 2 pkt 10", "art. 24 ust. 2 pkt 11", "art. 24 ust. 2 pkt 12"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩]
  refs := [⟨83, 0⟩, ⟨83, 0⟩, ⟨84, 0⟩, ⟨85, 0⟩, ⟨85, 0⟩, ⟨89, 0⟩, ⟨92, 0⟩, ⟨99, 0⟩, ⟨101, 0⟩, ⟨106, 0⟩, ⟨107, 0⟩, ⟨115, 0⟩, ⟨116, 0⟩, ⟨118, 0⟩, ⟨121, 0⟩, ⟨122, 0⟩, ⟨122, 0⟩, ⟨124, 39⟩, ⟨87, 48⟩, ⟨119, 48⟩, ⟨97, 51⟩, ⟨99, 51⟩, ⟨100, 51⟩, ⟨104, 51⟩, ⟨107, 69⟩, ⟨107, 69⟩, ⟨125, 69⟩, ⟨101, 88⟩, ⟨126, 89⟩, ⟨127, 96⟩, ⟨109, 107⟩]
  repealed := [82, 103]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139]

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

end PlLaw.Acts.DU_2015_933

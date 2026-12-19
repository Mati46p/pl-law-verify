import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/289: Ustawa z dnia 13 stycznia 2023 r. o zmianie ustawy - Kodeks postępowania cywilnego oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_289
open PlLaw

def act : Act where
  eli := "DU/2023/289"
  title := "Ustawa z dnia 13 stycznia 2023 r. o zmianie ustawy - Kodeks postępowania cywilnego oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 2 lit. c", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 5 lit. d", "art. 3 pkt 5 lit. e", "art. 3 pkt 6", "art. 3 pkt 6 lit. a", "art. 3 pkt 6 lit. b", "art. 3 pkt 7", "art. 3 pkt 7 lit. a", "art. 3 pkt 7 lit. b", "art. 3 pkt 7 lit. c", "art. 3 pkt 7 lit. d", "art. 3 pkt 7 lit. e", "art. 3 pkt 8", "art. 3 pkt 8 lit. a", "art. 3 pkt 8 lit. b", "art. 3 pkt 8 lit. c", "art. 3 pkt 8 lit. d", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 10 lit. a", "art. 3 pkt 10 lit. b", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 13 lit. a", "art. 3 pkt 13 lit. b", "art. 3 pkt 13 lit. c", "art. 3 pkt 13 lit. d", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 16", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 5", "art. 4 pkt 3", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 4", "art. 6 pkt 4 lit. a", "art. 6 pkt 4 lit. b", "art. 6 pkt 4 lit. c", "art. 6 pkt 4 lit. d", "art. 6 pkt 5", "art. 6 pkt 5 lit. a", "art. 6 pkt 5 lit. b", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 7 lit. a", "art. 6 pkt 7 lit. b", "art. 6 pkt 7 lit. c", "art. 6 pkt 8", "art. 6 pkt 9", "art. 6 pkt 10", "art. 6 pkt 11", "art. 6 pkt 11 lit. a", "art. 6 pkt 11 lit. b", "art. 6 pkt 12", "art. 6 pkt 12 lit. a", "art. 6 pkt 12 lit. b", "art. 6 pkt 13", "art. 6a", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 2 lit. a", "art. 8 pkt 2 lit. b", "art. 8 pkt 3", "art. 8 pkt 3 lit. a", "art. 8 pkt 3 lit. b", "art. 8 pkt 3 lit. c", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 8 pkt 6 lit. a", "art. 8 pkt 6 lit. b", "art. 8 pkt 6 lit. c", "art. 8 pkt 6 lit. d", "art. 8 pkt 6 lit. e", "art. 8 pkt 6 lit. f", "art. 8 pkt 7", "art. 8 pkt 7 lit. a", "art. 8 pkt 7 lit. b", "art. 8 pkt 8", "art. 8 pkt 8 lit. a", "art. 8 pkt 8 lit. b", "art. 8 pkt 8 lit. c", "art. 8 pkt 9", "art. 8 pkt 9 lit. a", "art. 8 pkt 9 lit. b", "art. 8 pkt 9 lit. c", "art. 8 pkt 9 lit. d", "art. 8 pkt 10", "art. 8 pkt 11", "art. 8 pkt 11 lit. a", "art. 8 pkt 11 lit. b", "art. 8 pkt 12", "art. 8 pkt 13", "art. 8 pkt 14", "art. 8 pkt 14 lit. a", "art. 8 pkt 14 lit. b", "art. 8 pkt 14 lit. c", "art. 8 pkt 14 lit. d", "art. 8 pkt 15", "art. 8 pkt 16", "art. 8 pkt 16 lit. a", "art. 8 pkt 16 lit. b", "art. 8 pkt 16 lit. c", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11ab", "art. 11ab pkt 1", "art. 11ab pkt 2", "art. 11ab pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 6", "art. 14 pkt 7"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .art⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .art⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .art⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩]
  refs := [⟨165, 60⟩, ⟨163, 71⟩, ⟨166, 73⟩, ⟨166, 159⟩, ⟨166, 163⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170]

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

end PlLaw.Acts.DU_2023_289

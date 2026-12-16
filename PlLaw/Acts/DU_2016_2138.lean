import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/2138: Ustawa z dnia 16 listopada 2016 r. o zmianie ustawy o powszechnym obowiązku obrony Rzeczypospolitej Polskiej oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2016-11-16), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_2138
open PlLaw

def act : Act where
  eli := "DU/2016/2138"
  title := "Ustawa z dnia 16 listopada 2016 r. o zmianie ustawy o powszechnym obowiązku obrony Rzeczypospolitej Polskiej oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 17 lit. c", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 22 lit. c", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 39 lit. a", "art. 1 pkt 39 lit. b", "art. 1 pkt 39 lit. c", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 42", "art. 1 pkt 43", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 6 pkt 5", "art. 6 pkt 5 lit. a", "art. 6 pkt 5 lit. b", "art. 6 pkt 5 lit. c", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 8", "art. 6 pkt 8 lit. a", "art. 6 pkt 8 lit. b", "art. 6 pkt 8 lit. c", "art. 6 pkt 9", "art. 6 pkt 10", "art. 6 pkt 11", "art. 6 pkt 12", "art. 7", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 5", "art. 21 pkt 5 lit. a", "art. 21 pkt 5 lit. b", "art. 21 pkt 6", "art. 21 pkt 7", "art. 21 pkt 8", "art. 21 pkt 9", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 23", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 28"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .art⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .art⟩]
  refs := [⟨174, 0⟩, ⟨174, 0⟩, ⟨175, 0⟩, ⟨176, 86⟩, ⟨177, 150⟩, ⟨178, 166⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179]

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

end PlLaw.Acts.DU_2016_2138

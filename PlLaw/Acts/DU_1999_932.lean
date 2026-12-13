import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1999/932: Ustawa z dnia 7 października 1999 r. o wspieraniu restrukturyzacji przemysłowego potencjału obronnego i modernizacji technicznej Sił Zbrojnych Rzeczypospolitej Polskiej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2020/1663 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1999_932
open PlLaw

def act : Act where
  eli := "DU/1999/932"
  title := "Ustawa z dnia 7 października 1999 r. o wspieraniu restrukturyzacji przemysłowego potencjału obronnego i modernizacji technicznej Sił Zbrojnych Rzeczypospolitej Polskiej."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 4 pkt 10", "art. 4 pkt 11", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 5 pkt 1 lit. e", "art. 5 pkt 1 lit. f", "art. 5 pkt 1 lit. g", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5a", "art. 5a pkt 1", "art. 5a pkt 2", "art. 5a pkt 3", "art. 5a pkt 4", "art. 5b", "art. 5b ust. 1", "art. 5b ust. 2", "art. 5b ust. 3", "art. 5b ust. 4", "art. 5b ust. 5", "art. 5b ust. 6", "art. 5b ust. 6 pkt 1", "art. 5b ust. 6 pkt 2", "art. 5b ust. 6 pkt 3", "art. 5b ust. 6 pkt 4", "art. 5b ust. 7", "art. 5b ust. 7 pkt 1", "art. 5b ust. 7 pkt 2", "art. 5b ust. 7 pkt 3", "art. 5b ust. 7 pkt 4", "art. 5b ust. 7 pkt 5", "art. 5b ust. 8", "art. 5b ust. 9", "art. 5b ust. 10", "art. 5b ust. 11", "art. 5b ust. 12", "art. 5b ust. 13", "art. 5b ust. 14", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 2 pkt 4", "art. 10 ust. 2 pkt 5", "art. 10 ust. 2 pkt 6", "art. 10 ust. 3", "art. 10 ust. 4", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1a", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 2 pkt 3", "art. 14 ust. 2 pkt 4", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 4 pkt 1", "art. 14 ust. 4 pkt 2", "art. 14 ust. 4 pkt 3", "art. 14 ust. 4 pkt 4", "art. 14 ust. 4 pkt 5", "art. 14 ust. 4 pkt 6", "art. 14 ust. 5", "art. 14 ust. 5 pkt 1", "art. 14 ust. 5 pkt 2", "art. 14 ust. 5 pkt 3", "art. 14 ust. 5 pkt 4", "art. 14 ust. 5 pkt 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 4", "art. 15 ust. 2 pkt 5", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .art⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩]
  refs := [⟨20, 4⟩, ⟨25, 4⟩, ⟨43, 4⟩, ⟨44, 4⟩, ⟨15, 5⟩, ⟨15, 6⟩, ⟨63, 6⟩, ⟨70, 6⟩, ⟨72, 25⟩, ⟨42, 26⟩, ⟨44, 27⟩, ⟨58, 27⟩, ⟨64, 27⟩, ⟨66, 30⟩, ⟨42, 36⟩, ⟨72, 36⟩, ⟨40, 44⟩, ⟨40, 45⟩, ⟨72, 68⟩, ⟨34, 75⟩, ⟨100, 76⟩, ⟨101, 76⟩, ⟨102, 76⟩, ⟨105, 76⟩, ⟨138, 76⟩, ⟨92, 77⟩, ⟨95, 78⟩, ⟨114, 82⟩, ⟨34, 91⟩, ⟨34, 99⟩, ⟨34, 104⟩, ⟨89, 105⟩, ⟨34, 107⟩, ⟨136, 109⟩, ⟨34, 130⟩, ⟨98, 131⟩, ⟨100, 131⟩, ⟨92, 132⟩, ⟨95, 132⟩, ⟨97, 132⟩]
  repealed := [11, 12, 74, 143, 145]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 146, 147]

/-- dubel: art. 16 pkt 4 -/
theorem dup_0 : own[146]! = own[147]! := by decide +kernel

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[146]! = own[147]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0⟩

end PlLaw.Acts.DU_1999_932

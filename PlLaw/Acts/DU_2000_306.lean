import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2000/306: Ustawa z dnia 3 marca 2000 r. o wynagradzaniu osób kierujących niektórymi podmiotami prawnymi. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2019/2136 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2000_306
open PlLaw

def act : Act where
  eli := "DU/2000/306"
  title := "Ustawa z dnia 3 marca 2000 r. o wynagradzaniu osób kierujących niektórymi podmiotami prawnymi."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1a", "art. 6 ust. 1a pkt 1", "art. 6 ust. 1a pkt 2", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 5 lit. a", "art. 8 pkt 5 lit. b", "art. 8 pkt 6", "art. 8 pkt 6a", "art. 8 pkt 6a lit. a", "art. 8 pkt 6a lit. b", "art. 8 pkt 7", "art. 8 pkt 8", "art. 8 pkt 9", "art. 8 pkt 10", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1a", "art. 10 ust. 1a pkt 1", "art. 10 ust. 1a pkt 2", "art. 10 ust. 1b", "art. 10 ust. 1c", "art. 10 ust. 2", "art. 10 ust. 2a", "art. 10 ust. 2b", "art. 10 ust. 3", "art. 10 ust. 3a", "art. 10 ust. 3a pkt 1", "art. 10 ust. 3a pkt 1 lit. a", "art. 10 ust. 3a pkt 1 lit. b", "art. 10 ust. 3a pkt 1 lit. c", "art. 10 ust. 3a pkt 2", "art. 10 ust. 3a pkt 2 lit. a", "art. 10 ust. 3a pkt 2 lit. b", "art. 10 ust. 3a pkt 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 7", "art. 10 ust. 7a", "art. 10 ust. 7a pkt 1", "art. 10 ust. 7a pkt 2", "art. 10 ust. 7b", "art. 10 ust. 8", "art. 10 ust. 9", "art. 10 ust. 9 pkt 1", "art. 10 ust. 9 pkt 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15a", "art. 15aa", "art. 15b", "art. 16", "art. 29b", "art. 29b ust. 1", "art. 29b ust. 2", "art. 29c", "art. 29d", "art. 29d ust. 1", "art. 29d ust. 2", "art. 29e", "art. 29e ust. 1", "art. 29e ust. 2", "art. 29f", "art. 29f ust. 1", "art. 29f ust. 2", "art. 29g", "art. 30", "pkt 1", "pkt 2", "pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩]
  refs := [⟨23, 0⟩, ⟨56, 0⟩, ⟨60, 0⟩, ⟨19, 1⟩, ⟨20, 1⟩, ⟨21, 1⟩, ⟨22, 1⟩, ⟨37, 1⟩, ⟨37, 1⟩, ⟨45, 1⟩, ⟨72, 1⟩, ⟨75, 1⟩, ⟨88, 1⟩, ⟨25, 2⟩, ⟨104, 2⟩, ⟨46, 3⟩, ⟨49, 8⟩, ⟨117, 8⟩, ⟨120, 8⟩, ⟨123, 8⟩, ⟨52, 12⟩, ⟨38, 17⟩, ⟨53, 17⟩, ⟨70, 17⟩, ⟨89, 17⟩, ⟨92, 17⟩, ⟨32, 18⟩, ⟨35, 18⟩, ⟨38, 18⟩, ⟨43, 18⟩, ⟨53, 18⟩, ⟨89, 18⟩, ⟨101, 18⟩, ⟨113, 18⟩, ⟨33, 19⟩, ⟨34, 19⟩, ⟨37, 19⟩, ⟨66, 19⟩, ⟨70, 19⟩, ⟨72, 19⟩, ⟨73, 19⟩, ⟨77, 19⟩, ⟨81, 19⟩, ⟨88, 19⟩, ⟨92, 19⟩, ⟨99, 19⟩, ⟨75, 20⟩, ⟨84, 22⟩, ⟨57, 25⟩, ⟨105, 25⟩, ⟨117, 25⟩, ⟨120, 25⟩, ⟨123, 25⟩, ⟨37, 28⟩, ⟨37, 28⟩, ⟨59, 28⟩, ⟨109, 32⟩, ⟨98, 33⟩, ⟨109, 44⟩, ⟨112, 44⟩, ⟨114, 44⟩, ⟨116, 44⟩, ⟨119, 44⟩, ⟨122, 44⟩, ⟨124, 44⟩, ⟨109, 65⟩, ⟨109, 101⟩]
  repealed := [4, 5, 6, 7, 11, 13, 14, 15, 24, 26, 27, 29, 30, 41, 47, 48, 58, 74]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 30]
  gaps := [(16, 30)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125]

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
-- luka: art. 16 -> art. 30

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2000_306

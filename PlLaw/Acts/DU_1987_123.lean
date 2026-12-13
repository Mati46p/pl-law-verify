import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1987/123: Ustawa z dnia 15 lipca 1987 r. o Rzeczniku Praw Obywatelskich. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1264 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1987_123
open PlLaw

def act : Act where
  eli := "DU/1987/123"
  title := "Ustawa z dnia 15 lipca 1987 r. o Rzeczniku Praw Obywatelskich."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2a", "art. 1 ust. 2b", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 6", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7a", "art. 7b", "art. 7c", "art. 7c ust. 1", "art. 7c ust. 2", "art. 7c ust. 3", "art. 7c ust. 4", "art. 7c ust. 4 pkt 1", "art. 7c ust. 4 pkt 2", "art. 7c ust. 4 pkt 3", "art. 7c ust. 4 pkt 4", "art. 7c ust. 4 pkt 5", "art. 7d", "art. 7d ust. 1", "art. 7d ust. 2", "art. 7d ust. 3", "art. 7d ust. 4", "art. 7d ust. 5", "art. 7d ust. 6", "art. 7d ust. 7", "art. 7d ust. 8", "art. 7d ust. 9", "art. 7e", "art. 7e ust. 1", "art. 7e ust. 2", "art. 7e ust. 3", "art. 7e ust. 3 pkt 1", "art. 7e ust. 3 pkt 2", "art. 7e ust. 3 pkt 3", "art. 7e ust. 3 pkt 4", "art. 7e ust. 3 pkt 5", "art. 7e ust. 4", "art. 7e ust. 5", "art. 7e ust. 6", "art. 7f", "art. 7f ust. 1", "art. 7f ust. 2", "art. 7g", "art. 7h", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 2a", "art. 9 pkt 2b", "art. 9 pkt 3", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 1 pkt 4", "art. 11 ust. 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 3", "art. 13 ust. 1 pkt 4", "art. 13 ust. 1a", "art. 13 ust. 1a pkt 1", "art. 13 ust. 1a pkt 2", "art. 13 ust. 1b", "art. 13 ust. 1b pkt 1", "art. 13 ust. 1b pkt 2", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 16 ust. 2 pkt 3", "art. 16 ust. 2 pkt 4", "art. 16 ust. 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 1 pkt 3", "art. 17 ust. 1 pkt 4", "art. 17 ust. 2", "art. 17a", "art. 17b", "art. 17b pkt 1", "art. 17b pkt 2", "art. 17b pkt 3", "art. 17c", "art. 17c ust. 1", "art. 17c ust. 2", "art. 17c ust. 3", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 1 pkt 3", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 20 ust. 7", "art. 21", "art. 22", "art. 23", "art. 28"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩]
  refs := [⟨150, 7⟩, ⟨52, 29⟩, ⟨67, 29⟩, ⟨43, 34⟩, ⟨44, 34⟩, ⟨60, 42⟩, ⟨64, 50⟩, ⟨64, 61⟩, ⟨67, 66⟩, ⟨95, 70⟩, ⟨90, 86⟩, ⟨125, 89⟩, ⟨113, 105⟩, ⟨145, 133⟩]
  repealed := [157, 158]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 28]
  gaps := [(23, 28)]
  held := [15]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162]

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
-- luka: art. 23 -> art. 28

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [15]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 3 ust. 6 (K 20/20)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1987_123

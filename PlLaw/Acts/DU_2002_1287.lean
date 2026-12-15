import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1287: Ustawa z dnia 30 sierpnia 2002 r. o restrukturyzacji niektórych należności publicznoprawnych od przedsiębiorców. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2020/2183 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2002_1287
open PlLaw

def act : Act where
  eli := "DU/2002/1287"
  title := "Ustawa z dnia 30 sierpnia 2002 r. o restrukturyzacji niektórych należności publicznoprawnych od przedsiębiorców."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 6 lit. a", "art. 2 pkt 6 lit. b", "art. 2 pkt 6 lit. c", "art. 2 pkt 6 lit. d", "art. 2 pkt 6 lit. e", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 4", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 1 lit. a", "art. 6 ust. 1 pkt 1 lit. b", "art. 6 ust. 1 pkt 1 lit. c", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 2 lit. a", "art. 6 ust. 1 pkt 2 lit. b", "art. 6 ust. 1 pkt 2 lit. c", "art. 6 ust. 1 pkt 2 lit. d", "art. 6 ust. 1 pkt 2 lit. e", "art. 6 ust. 1 pkt 3", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7 ust. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10a", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 2 lit. a", "art. 13 ust. 2 pkt 2 lit. b", "art. 13 ust. 2 pkt 2 lit. c", "art. 13 ust. 2 pkt 3", "art. 13 ust. 2 pkt 4", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 18 ust. 7", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 1 pkt 3", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 19 ust. 6", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 1a", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 21 ust. 6", "art. 21 ust. 7", "art. 21 ust. 8", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 23", "art. 23 ust. 1", "art. 23 ust. 1 pkt 1", "art. 23 ust. 1 pkt 2", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 23 ust. 2 pkt 3", "art. 23 ust. 2 pkt 3 lit. a", "art. 23 ust. 2 pkt 3 lit. b", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .art⟩]
  refs := [⟨69, 5⟩, ⟨116, 5⟩, ⟨126, 5⟩, ⟨101, 7⟩, ⟨159, 7⟩, ⟨58, 14⟩, ⟨59, 14⟩, ⟨60, 14⟩, ⟨61, 14⟩, ⟨62, 14⟩, ⟨162, 25⟩, ⟨164, 25⟩, ⟨8, 31⟩, ⟨10, 31⟩, ⟨23, 31⟩, ⟨59, 31⟩, ⟨71, 31⟩, ⟨85, 31⟩, ⟨92, 31⟩, ⟨68, 33⟩, ⟨74, 33⟩, ⟨79, 33⟩, ⟨87, 33⟩, ⟨66, 37⟩, ⟨133, 37⟩, ⟨76, 38⟩, ⟨82, 39⟩, ⟨120, 39⟩, ⟨81, 41⟩, ⟨75, 50⟩, ⟨102, 54⟩, ⟨102, 60⟩, ⟨146, 67⟩, ⟨76, 68⟩, ⟨103, 69⟩, ⟨144, 70⟩, ⟨145, 70⟩, ⟨80, 76⟩, ⟨146, 76⟩, ⟨38, 77⟩, ⟨73, 77⟩, ⟨71, 80⟩, ⟨76, 80⟩, ⟨120, 80⟩, ⟨60, 84⟩, ⟨72, 84⟩, ⟨92, 84⟩, ⟨93, 84⟩, ⟨102, 84⟩, ⟨103, 84⟩, ⟨107, 84⟩, ⟨116, 84⟩, ⟨122, 84⟩, ⟨116, 91⟩, ⟨122, 91⟩, ⟨69, 101⟩, ⟨112, 110⟩, ⟨149, 110⟩, ⟨33, 111⟩, ⟨38, 111⟩, ⟨150, 126⟩, ⟨70, 127⟩, ⟨156, 127⟩, ⟨100, 129⟩, ⟨132, 137⟩, ⟨134, 137⟩, ⟨156, 140⟩, ⟨61, 143⟩, ⟨105, 143⟩, ⟨108, 143⟩, ⟨109, 143⟩, ⟨124, 143⟩, ⟨71, 144⟩, ⟨73, 144⟩, ⟨74, 144⟩, ⟨76, 144⟩, ⟨168, 163⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 29, 30]
  gaps := [(26, 29)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177]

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
-- luka: art. 26 -> art. 29

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2002_1287

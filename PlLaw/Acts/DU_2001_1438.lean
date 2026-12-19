import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/1438: Ustawa z dnia 25 lipca 2001 r. o zmianie ustawy o zawodzie lekarza weterynarii i izbach lekarsko-weterynaryjnych, ustawy o zwalczaniu chorób zakaźnych zwierząt, badaniu zwierząt rzeźnych i mięsa oraz o Inspekcji Weterynaryjnej oraz ustawy o organizacji hodowli i rozrodzie zwierząt gospodarskich. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_1438
open PlLaw

def act : Act where
  eli := "DU/2001/1438"
  title := "Ustawa z dnia 25 lipca 2001 r. o zmianie ustawy o zawodzie lekarza weterynarii i izbach lekarsko-weterynaryjnych, ustawy o zwalczaniu chorób zakaźnych zwierząt, badaniu zwierząt rzeźnych i mięsa oraz o Inspekcji Weterynaryjnej oraz ustawy o organizacji hodowli i rozrodzie zwierząt gospodarskich."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2 pkt 2 lit. d", "art. 2 pkt 2 lit. e", "art. 2 pkt 2 lit. f", "art. 2 pkt 2 lit. g", "art. 2 pkt 2 lit. h", "art. 2 pkt 2 lit. i", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 9", "art. 2 pkt 9 lit. b", "art. 2 pkt 9 lit. c", "art. 2 pkt 23", "art. 2 pkt 23 lit. a", "art. 2 pkt 23 lit. b", "art. 2 pkt 24", "art. 2 pkt 24 lit. a", "art. 2 pkt 24 lit. b", "art. 2 pkt 24 lit. c", "art. 2 pkt 24 lit. d", "art. 2 pkt 25", "art. 2 pkt 26", "art. 2 pkt 27", "art. 2 pkt 27 lit. a", "art. 2 pkt 27 lit. b", "art. 2 pkt 28", "art. 2 pkt 29", "art. 2 pkt 30", "art. 2 pkt 31", "art. 2 pkt 32", "art. 2 pkt 32 lit. a", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 3 lit. c", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 3 ust. 2 pkt 4", "art. 3 ust. 2 pkt 5", "art. 3 ust. 2 pkt 6", "art. 3 ust. 2 pkt 7", "art. 3 ust. 3", "art. 15", "art. 16", "art. 16 pkt 11", "art. 16 pkt 12", "art. 16 pkt 13", "art. 16 pkt 14", "art. 16 pkt 14 lit. a", "art. 16 pkt 14 lit. b", "art. 16 pkt 15", "art. 16 pkt 16", "art. 16 pkt 17", "art. 16 pkt 18", "art. 16 pkt 19", "art. 16 pkt 20", "art. 16 pkt 21", "art. 16 pkt 22", "art. 16 pkt 23", "art. 16 pkt 24", "art. 16 pkt 24 lit. a", "art. 16 pkt 24 lit. b", "art. 4", "art. 4a", "art. 4a ust. 1", "art. 4a ust. 2", "art. 4a ust. 4", "art. 4a ust. 5", "art. 4a ust. 5 pkt 1", "art. 4a ust. 5 pkt 2", "art. 4a ust. 6", "art. 4a ust. 6 pkt 1", "art. 4a ust. 6 pkt 2", "art. 4a ust. 7", "art. 4a ust. 8", "art. 4a ust. 9", "art. 4a ust. 10", "art. 4b", "art. 5", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 1 lit. a", "art. 8 ust. 3 pkt 1 lit. b", "art. 8 ust. 3 pkt 1 lit. c", "art. 8 ust. 3 pkt 1 lit. d", "art. 8 ust. 3 pkt 1 lit. e", "art. 8 ust. 3 pkt 1 lit. f", "art. 8 ust. 3 pkt 1 lit. g", "art. 8 ust. 3 pkt 1 lit. h", "art. 8 ust. 3 pkt 1 lit. i", "art. 8 ust. 3 pkt 1 lit. j", "art. 8 ust. 3 pkt 2", "art. 8 ust. 3 pkt 2 lit. a", "art. 8 ust. 3 pkt 2 lit. b", "art. 8 ust. 3 pkt 2 lit. c", "art. 8 ust. 3 pkt 2 lit. d", "art. 8 ust. 3 pkt 3", "art. 8 ust. 3 pkt 4", "art. 8 ust. 3 pkt 5", "art. 8 ust. 3 pkt 6", "art. 8 ust. 3 pkt 7", "art. 8 ust. 3 pkt 8", "art. 8 ust. 3 pkt 8 lit. a", "art. 8 ust. 3 pkt 8 lit. c", "art. 8 ust. 3 pkt 8 lit. d", "art. 8 ust. 3 pkt 8 lit. e", "art. 8 ust. 3 pkt 8 lit. f", "art. 8 ust. 3 pkt 8 lit. h", "art. 8 ust. 3 pkt 8 lit. b", "art. 8 ust. 6", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 22", "art. 41"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .art⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩]
  refs := [⟨130, 3⟩, ⟨109, 5⟩, ⟨125, 5⟩, ⟨130, 5⟩, ⟨139, 5⟩, ⟨120, 42⟩, ⟨136, 42⟩, ⟨101, 86⟩, ⟨67, 103⟩, ⟨125, 103⟩, ⟨141, 105⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨71, 143⟩, ⟨83, 144⟩]
-- usterka: art. 16 pkt 14 -> art. 22
-- usterka: art. 16 pkt 24 -> art. 41

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2001_1438

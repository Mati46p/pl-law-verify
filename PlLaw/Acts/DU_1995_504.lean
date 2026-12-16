import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1995/504: Ustawa z dnia 21 lipca 1995 r. o zmianie ustawy o systemie oświaty oraz niektórych innych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1995_504
open PlLaw

def act : Act where
  eli := "DU/1995/504"
  title := "Ustawa z dnia 21 lipca 1995 r. o zmianie ustawy o systemie oświaty oraz niektórych innych ustaw."
  addrs := #["art. 34b", "art. 34b pkt 31", "art. 34b pkt 31 lit. a", "art. 34b pkt 31 lit. b", "art. 34b pkt 31 lit. c", "art. 34b pkt 31 lit. d", "art. 34b pkt 31 lit. e", "art. 34b pkt 31 lit. f", "art. 34b ust. 3", "art. 34b ust. 3 pkt 33", "art. 34b ust. 2", "art. 34b ust. 4", "art. 34b ust. 5", "art. 34b ust. 5 pkt 1", "art. 34b ust. 5 pkt 1 lit. a", "art. 34b ust. 5 pkt 1 lit. b", "art. 34b ust. 5 pkt 1 lit. c", "art. 34b ust. 5 pkt 1 lit. d", "art. 34b ust. 5 pkt 2", "art. 34b ust. 6", "art. 34b ust. 7", "art. 34b ust. 8", "art. 34b ust. 9", "art. 34b ust. 10", "art. 34b ust. 10 pkt 34", "art. 34b ust. 10 pkt 34 lit. a", "art. 34b ust. 10 pkt 34 lit. b", "art. 34b ust. 10 pkt 34 lit. c", "art. 34b ust. 10 pkt 35", "art. 34b ust. 10 pkt 1", "art. 34b ust. 10 pkt 1 lit. a", "art. 34b ust. 10 pkt 1 lit. b", "art. 34b ust. 10 pkt 2", "art. 34b ust. 10 pkt 37", "art. 34b ust. 10 pkt 38", "art. 34b ust. 10 pkt 39", "art. 34b ust. 10 pkt 40", "art. 34b ust. 10 pkt 41", "art. 34b ust. 10 pkt 42", "art. 34b ust. 10 pkt 43", "art. 34b ust. 10 pkt 43 lit. c", "art. 34b ust. 10 pkt 43 lit. d", "art. 34b ust. 10 pkt 45", "art. 34b ust. 10 pkt 47", "art. 34b ust. 10 pkt 47 lit. a", "art. 34b ust. 10 pkt 47 lit. b", "art. 34b ust. 10 pkt 47 lit. c", "art. 34b ust. 10 pkt 47 lit. d", "art. 34b ust. 10 pkt 47 lit. e", "art. 34b ust. 10 pkt 48", "art. 34b ust. 10 pkt 48 lit. a", "art. 34b ust. 10 pkt 48 lit. b", "art. 68c", "art. 68c ust. 1", "art. 68c ust. 2", "art. 68c ust. 3", "art. 68d", "art. 68d ust. 1", "art. 68d ust. 2", "art. 68d ust. 2 pkt 1", "art. 68d ust. 2 pkt 2", "art. 68d ust. 2 pkt 50", "art. 68d ust. 2 pkt 52", "art. 68d ust. 3", "art. 68d ust. 4", "art. 68d ust. 4 pkt 1", "art. 68d ust. 4 pkt 2", "art. 68d ust. 5", "art. 77", "art. 77 ust. 1", "art. 77 ust. 2", "art. 77 ust. 3", "art. 77 ust. 4", "art. 77 ust. 5", "art. 77 ust. 6", "art. 77 ust. 7", "art. 77 ust. 7 pkt 53", "art. 77 ust. 7 pkt 53 lit. a", "art. 77 ust. 7 pkt 53 lit. b", "art. 77 ust. 7 pkt 54", "art. 77 ust. 7 pkt 55", "art. 77 ust. 7 pkt 55 lit. c", "art. 77 ust. 7 pkt 55 lit. d", "art. 77 ust. 7 pkt 1", "art. 77 ust. 7 pkt 2", "art. 77 ust. 7 pkt 3", "art. 77 ust. 7 pkt 4", "art. 77 ust. 7 pkt 5", "art. 77 ust. 7 pkt 6", "art. 77 ust. 7 pkt 6 lit. e", "art. 77 ust. 7 pkt 57", "art. 77 ust. 7 pkt 58", "art. 77 ust. 7 pkt 59", "art. 77 ust. 7 pkt 59 lit. a", "art. 77 ust. 7 pkt 59 lit. b", "art. 77 ust. 7 pkt 59 lit. c", "art. 77 ust. 7 pkt 61", "art. 77 ust. 7 pkt 61 lit. a", "art. 77 ust. 7 pkt 61 lit. b", "art. 77 ust. 7 pkt 62", "art. 77 ust. 7 pkt 63", "art. 77 ust. 7 pkt 64", "art. 77 ust. 7 pkt 65", "art. 77 ust. 7 pkt 65 lit. a", "art. 77 ust. 7 pkt 65 lit. b", "art. 77 ust. 7 pkt 65 lit. c", "art. 77 ust. 7 pkt 66", "art. 77 ust. 7 pkt 68", "art. 77 ust. 7 pkt 68 lit. a", "art. 77 ust. 7 pkt 68 lit. b", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 7", "art. 7 pkt 5", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 8", "art. 7 pkt 13", "art. 7 pkt 18", "art. 7 pkt 22", "art. 7 pkt 28", "art. 7 pkt 30", "art. 7 pkt 32", "art. 7 pkt 36", "art. 7 pkt 44", "art. 7 pkt 46", "art. 7 pkt 49", "art. 7 pkt 51", "art. 7 pkt 56", "art. 7 pkt 60", "art. 7 pkt 67", "art. 78", "art. 84", "art. 90", "art. 104"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨76, 145⟩, ⟨92, 146⟩, ⟨102, 147⟩, ⟨107, 148⟩]
-- usterka: art. 77 ust. 7 pkt 53 -> art. 78
-- usterka: art. 77 ust. 7 pkt 59 -> art. 84
-- usterka: art. 77 ust. 7 pkt 65 -> art. 90
-- usterka: art. 77 ust. 7 pkt 68 -> art. 104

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

end PlLaw.Acts.DU_1995_504

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/1117: Ustawa z dnia 17 grudnia 1998 r. o zasadach użycia lub pobytu Sił Zbrojnych Rzeczypospolitej Polskiej poza granicami państwa. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2023-03-10), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1998_1117
open PlLaw

def act : Act where
  eli := "DU/1998/1117"
  title := "Ustawa z dnia 17 grudnia 1998 r. o zasadach użycia lub pobytu Sił Zbrojnych Rzeczypospolitej Polskiej poza granicami państwa."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. c", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 ust. 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 ust. 2", "art. 6", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 6a ust. 4", "art. 6a ust. 4 pkt 1", "art. 6a ust. 4 pkt 2", "art. 6a ust. 4 pkt 3", "art. 6a ust. 4 pkt 4", "art. 6a ust. 4 pkt 5", "art. 6a ust. 5", "art. 6a ust. 6", "art. 6a ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7a", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 1 pkt 1", "art. 7b ust. 1 pkt 2", "art. 7b ust. 1 pkt 3", "art. 7b ust. 1 pkt 4", "art. 7b ust. 1 pkt 5", "art. 7b ust. 1 pkt 6", "art. 7b ust. 1 pkt 7", "art. 7b ust. 1 pkt 8", "art. 7b ust. 1 pkt 9", "art. 7b ust. 1 pkt 9 lit. a", "art. 7b ust. 1 pkt 9 lit. b", "art. 7b ust. 2", "art. 7b ust. 3", "art. 7b ust. 4", "art. 7b ust. 5", "art. 7c", "art. 7c pkt 1", "art. 7c pkt 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 9b ust. 3", "art. 9b ust. 4", "art. 9b ust. 5", "art. 9b ust. 6", "art. 9b ust. 7", "art. 9b ust. 7 pkt 1", "art. 9b ust. 7 pkt 2", "art. 9b ust. 7 pkt 3", "art. 9b ust. 7 pkt 4", "art. 9b ust. 7 pkt 5", "art. 9b ust. 8", "art. 9b ust. 8 pkt 1", "art. 9b ust. 8 pkt 1 lit. a", "art. 9b ust. 8 pkt 1 lit. b", "art. 9b ust. 8 pkt 1 lit. c", "art. 9b ust. 8 pkt 1 lit. d", "art. 9b ust. 8 pkt 1 lit. e", "art. 9b ust. 8 pkt 2", "art. 9b ust. 8 pkt 2 lit. a", "art. 9b ust. 8 pkt 2 lit. b", "art. 9b ust. 8 pkt 2 lit. c", "art. 9b ust. 9", "art. 9b ust. 9 pkt 1", "art. 9b ust. 9 pkt 2", "art. 9b ust. 9 pkt 3", "art. 9b ust. 9 pkt 4", "art. 9b ust. 9 pkt 5", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 13"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩]
  refs := [⟨73, 1⟩, ⟨42, 2⟩, ⟨76, 2⟩, ⟨78, 2⟩, ⟨14, 3⟩, ⟨64, 4⟩, ⟨14, 5⟩, ⟨18, 7⟩, ⟨24, 12⟩, ⟨24, 16⟩, ⟨44, 42⟩, ⟨57, 42⟩]
  repealed := [69]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110]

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

end PlLaw.Acts.DU_1998_1117

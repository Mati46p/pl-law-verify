import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/1117: Ustawa z dnia 17 grudnia 1998 r. o zasadach użycia lub pobytu Sił Zbrojnych Rzeczypospolitej Polskiej poza granicami państwa. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1998_1117
open PlLaw

def act : Act where
  eli := "DU/1998/1117"
  title := "Ustawa z dnia 17 grudnia 1998 r. o zasadach użycia lub pobytu Sił Zbrojnych Rzeczypospolitej Polskiej poza granicami państwa."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. aa", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 1 lit. d", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2 pkt 2 lit. d", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 6", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 6a ust. 4", "art. 6a ust. 4 pkt 1", "art. 6a ust. 4 pkt 2", "art. 6a ust. 4 pkt 3", "art. 6a ust. 4 pkt 4", "art. 6a ust. 4 pkt 5", "art. 6a ust. 5", "art. 6a ust. 6", "art. 6a ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7a", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 1 pkt 1", "art. 7b ust. 1 pkt 2", "art. 7b ust. 1 pkt 3", "art. 7b ust. 1 pkt 4", "art. 7b ust. 1 pkt 5", "art. 7b ust. 1 pkt 6", "art. 7b ust. 1 pkt 7", "art. 7b ust. 1 pkt 8", "art. 7b ust. 1 pkt 9", "art. 7b ust. 1 pkt 9 lit. a", "art. 7b ust. 1 pkt 9 lit. b", "art. 7b ust. 2", "art. 7b ust. 3", "art. 7b ust. 4", "art. 7b ust. 5", "art. 7c", "art. 7c pkt 1", "art. 7c pkt 2", "art. 7d", "art. 7d ust. 1", "art. 7d ust. 1 pkt 1", "art. 7d ust. 1 pkt 2", "art. 7d ust. 1 pkt 2 lit. a", "art. 7d ust. 1 pkt 2 lit. b", "art. 7d ust. 2", "art. 7d ust. 3", "art. 7d ust. 4", "art. 7d ust. 5", "art. 7d ust. 6", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9a", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 9b ust. 3", "art. 9b ust. 4", "art. 9b ust. 5", "art. 9b ust. 6", "art. 9b ust. 7", "art. 9b ust. 7 pkt 1", "art. 9b ust. 7 pkt 2", "art. 9b ust. 7 pkt 3", "art. 9b ust. 7 pkt 4", "art. 9b ust. 7 pkt 5", "art. 9b ust. 8", "art. 9b ust. 8 pkt 1", "art. 9b ust. 8 pkt 1 lit. a", "art. 9b ust. 8 pkt 1 lit. b", "art. 9b ust. 8 pkt 1 lit. c", "art. 9b ust. 8 pkt 1 lit. d", "art. 9b ust. 8 pkt 1 lit. e", "art. 9b ust. 8 pkt 2", "art. 9b ust. 8 pkt 2 lit. a", "art. 9b ust. 8 pkt 2 lit. b", "art. 9b ust. 8 pkt 2 lit. c", "art. 9b ust. 9", "art. 9b ust. 9 pkt 1", "art. 9b ust. 9 pkt 2", "art. 9b ust. 9 pkt 3", "art. 9b ust. 9 pkt 4", "art. 9b ust. 9 pkt 5", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 13"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩]
  refs := [⟨94, 1⟩, ⟨52, 2⟩, ⟨98, 2⟩, ⟨100, 2⟩, ⟨19, 3⟩, ⟨85, 5⟩, ⟨20, 6⟩, ⟨26, 9⟩, ⟨34, 17⟩, ⟨34, 23⟩, ⟨54, 52⟩, ⟨67, 52⟩]
  repealed := [90]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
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

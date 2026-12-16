import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1994/3: Ustawa z dnia 29 grudnia 1993 r. o zmianie ustawy o gospodarowaniu nieruchomościami rolnymi Skarbu Państwa oraz o zmianie niektórych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1994_3
open PlLaw

def act : Act where
  eli := "DU/1994/3"
  title := "Ustawa z dnia 29 grudnia 1993 r. o zmianie ustawy o gospodarowaniu nieruchomościami rolnymi Skarbu Państwa oraz o zmianie niektórych ustaw."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 3", "art. 1 pkt 2", "art. 1 pkt 4", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 4 pkt 5", "art. 1 ust. 5", "art. 1 ust. 6", "art. 1 ust. 6 pkt 7", "art. 1 ust. 6 pkt 7 lit. a", "art. 1 ust. 6 pkt 7 lit. b", "art. 1 ust. 6 pkt 8", "art. 1 ust. 6 pkt 8 lit. a", "art. 1 ust. 6 pkt 8 lit. b", "art. 1 ust. 6 pkt 8 lit. c", "art. 1 ust. 6 pkt 10", "art. 17b", "art. 17b ust. 1", "art. 17b ust. 2", "art. 17b ust. 3", "art. 17b ust. 3 pkt 11", "art. 17b ust. 3 pkt 13", "art. 17b ust. 3 pkt 13 lit. a", "art. 17b ust. 3 pkt 13 lit. b", "art. 17b ust. 3 pkt 14", "art. 17b ust. 3 pkt 15", "art. 17b ust. 3 pkt 15 lit. a", "art. 17b ust. 3 pkt 1", "art. 17b ust. 3 pkt 2", "art. 17b ust. 3 pkt 2 lit. b", "art. 17b ust. 3 pkt 3", "art. 17b ust. 3 pkt 4", "art. 17b ust. 3 pkt 5", "art. 17b ust. 3 pkt 6", "art. 17b ust. 3 pkt 17", "art. 17b ust. 3 pkt 18", "art. 17b ust. 3 pkt 18 lit. a", "art. 17b ust. 3 pkt 18 lit. b", "art. 17b ust. 3 pkt 18 lit. c", "art. 17b ust. 3 pkt 20", "art. 17b ust. 3 pkt 20 lit. a", "art. 17b ust. 3 pkt 20 lit. b", "art. 17b ust. 3 pkt 21", "art. 17b ust. 4", "art. 17b ust. 4 pkt 22", "art. 17b ust. 5", "art. 17b ust. 5 pkt 24", "art. 17b ust. 5 pkt 24 lit. a", "art. 17b ust. 5 pkt 24 lit. b", "art. 17b ust. 5 pkt 1", "art. 17b ust. 5 pkt 2", "art. 17b ust. 5 pkt 25", "art. 17b ust. 5 pkt 26", "art. 17b ust. 5 pkt 26 lit. a", "art. 17b ust. 5 pkt 26 lit. b", "art. 17b ust. 6", "art. 17b ust. 6 pkt 28", "art. 17b ust. 6 pkt 30", "art. 17b ust. 6 pkt 31", "art. 17b ust. 6 pkt 1", "art. 17b ust. 6 pkt 2", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 43 ust. 3", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 46", "art. 46 ust. 1", "art. 46 ust. 1 pkt 1", "art. 46 ust. 1 pkt 2", "art. 46 ust. 2", "art. 46 ust. 2 pkt 32", "art. 46 ust. 2 pkt 32 lit. a", "art. 46 ust. 2 pkt 32 lit. b", "art. 46 ust. 2 pkt 33", "art. 46 ust. 2 pkt 34", "art. 46 ust. 2 pkt 35", "art. 46 ust. 2 pkt 36", "art. 2", "art. 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 2 lit. a", "art. 5 pkt 2 lit. b", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 15", "art. 15 ust. 1", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 pkt 2", "art. 21 pkt 1", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 6", "art. 21 pkt 9", "art. 21 pkt 12", "art. 21 pkt 16", "art. 21 pkt 19", "art. 21 pkt 23", "art. 21 pkt 27", "art. 21 pkt 29"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩]
  refs := [⟨114, 0⟩, ⟨119, 86⟩, ⟨26, 94⟩, ⟨24, 118⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1994_3

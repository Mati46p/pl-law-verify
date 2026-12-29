import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/622: Ustawa z dnia 4 kwietnia 2025 r. o zmianie niektórych ustaw w celu wyeliminowania nieprawidłowości w systemie wizowym Rzeczypospolitej Polskiej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-04-04), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2025_622
open PlLaw

def act : Act where
  eli := "DU/2025/622"
  title := "Ustawa z dnia 4 kwietnia 2025 r. o zmianie niektórych ustaw w celu wyeliminowania nieprawidłowości w systemie wizowym Rzeczypospolitej Polskiej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 6 pkt 4 lit. a", "art. 6 pkt 4 lit. b", "art. 6 pkt 5", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 7 lit. a", "art. 6 pkt 7 lit. b", "art. 6 pkt 8", "art. 6 pkt 8 lit. a", "art. 6 pkt 8 lit. b", "art. 6 pkt 8 lit. c", "art. 6 pkt 8 lit. d", "art. 6 pkt 8 lit. e", "art. 6 pkt 8 lit. f", "art. 6 pkt 8 lit. g", "art. 6 pkt 8 lit. h", "art. 6 pkt 8 lit. i", "art. 6 pkt 9", "art. 6 pkt 9 lit. a", "art. 6 pkt 9 lit. b", "art. 6 pkt 9 lit. c", "art. 6 pkt 10", "art. 6 pkt 10 lit. a", "art. 6 pkt 10 lit. b", "art. 6 pkt 11", "art. 6 pkt 12", "art. 6 pkt 13", "art. 6 pkt 14", "art. 6 pkt 15", "art. 6 pkt 15 lit. a", "art. 6 pkt 15 lit. b", "art. 6 pkt 15 lit. c", "art. 6 pkt 16", "art. 6 pkt 17", "art. 7", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 2 lit. a", "art. 10 pkt 2 lit. b", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 pkt 7", "art. 10 pkt 8", "art. 10 pkt 9", "art. 10 pkt 10", "art. 10 pkt 11", "art. 10 pkt 11 lit. a", "art. 10 pkt 11 lit. b", "art. 10 pkt 12", "art. 10 pkt 13", "art. 10 pkt 14", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 4", "art. 13", "art. 13 ust. 1", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 4", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 32", "art. 33", "art. 33 ust. 1", "art. 33 ust. 1 pkt 1", "art. 33 ust. 1 pkt 2", "art. 33 ust. 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 1 pkt 4", "art. 36 ust. 1 pkt 5", "art. 36 ust. 1 pkt 6", "art. 36 ust. 1 pkt 7", "art. 36 ust. 1 pkt 8", "art. 36 ust. 1 pkt 9", "art. 36 ust. 1 pkt 10", "art. 36 ust. 2", "art. 36 ust. 2 pkt 1", "art. 36 ust. 2 pkt 2", "art. 36 ust. 3", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 38", "art. 38 ust. 1", "art. 38 ust. 1 pkt 1", "art. 38 ust. 1 pkt 2", "art. 38 ust. 1 pkt 3", "art. 38 ust. 1 pkt 4", "art. 38 ust. 1 pkt 5", "art. 38 ust. 1 pkt 6", "art. 38 ust. 1 pkt 7", "art. 38 ust. 1 pkt 8", "art. 38 ust. 1 pkt 9", "art. 38 ust. 1 pkt 10", "art. 38 ust. 2", "art. 38 ust. 3", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 39 pkt 3", "art. 39 pkt 4", "art. 39 pkt 5", "art. 39 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩]
  refs := [⟨91, 0⟩, ⟨94, 0⟩, ⟨95, 0⟩, ⟨95, 0⟩, ⟨95, 0⟩, ⟨97, 0⟩, ⟨98, 0⟩, ⟨100, 0⟩, ⟨101, 0⟩, ⟨102, 0⟩, ⟨181, 0⟩, ⟨104, 18⟩, ⟨104, 18⟩, ⟨181, 18⟩, ⟨107, 21⟩, ⟨181, 21⟩, ⟨109, 22⟩, ⟨110, 22⟩, ⟨111, 22⟩, ⟨112, 22⟩, ⟨112, 22⟩, ⟨113, 22⟩, ⟨114, 22⟩, ⟨115, 22⟩, ⟨117, 22⟩, ⟨121, 22⟩, ⟨122, 22⟩, ⟨124, 22⟩, ⟨124, 22⟩, ⟨125, 22⟩, ⟨129, 22⟩, ⟨131, 22⟩, ⟨181, 24⟩, ⟨104, 65⟩, ⟨104, 65⟩, ⟨108, 65⟩, ⟨132, 65⟩, ⟨132, 65⟩, ⟨133, 65⟩, ⟨182, 65⟩, ⟨163, 66⟩, ⟨181, 66⟩, ⟨134, 67⟩, ⟨137, 70⟩, ⟨138, 70⟩, ⟨139, 70⟩, ⟨166, 70⟩, ⟨181, 70⟩, ⟨181, 91⟩, ⟨181, 92⟩, ⟨181, 103⟩, ⟨181, 105⟩, ⟨181, 106⟩, ⟨181, 109⟩, ⟨181, 110⟩, ⟨181, 111⟩, ⟨181, 112⟩, ⟨181, 114⟩, ⟨181, 116⟩, ⟨181, 117⟩, ⟨181, 118⟩, ⟨181, 122⟩, ⟨181, 123⟩, ⟨181, 126⟩, ⟨181, 129⟩, ⟨181, 130⟩, ⟨182, 133⟩, ⟨180, 135⟩, ⟨181, 140⟩, ⟨180, 143⟩, ⟨180, 146⟩, ⟨180, 162⟩, ⟨180, 165⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185]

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

end PlLaw.Acts.DU_2025_622

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1936/282: Ustawa z dnia 28 kwietnia 1936 r. - Prawo wekslowe. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2021-12-21), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1936_282
open PlLaw

def act : Act where
  eli := "DU/1936/282"
  title := "Ustawa z dnia 28 kwietnia 1936 r. - Prawo wekslowe."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11a", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 43 pkt 3", "art. 44", "art. 45", "art. 46", "art. 47", "art. 48", "art. 48 pkt 1", "art. 48 pkt 2", "art. 48 pkt 3", "art. 48 pkt 4", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 49 pkt 4", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 54 ust. 1", "art. 55", "art. 55 ust. 2", "art. 56", "art. 57", "art. 58", "art. 58 ust. 3", "art. 59", "art. 60", "art. 61", "art. 62", "art. 63", "art. 63 ust. 1", "art. 64", "art. 65", "art. 66", "art. 66 pkt 1", "art. 66 pkt 2", "art. 66 ust. 2", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 75", "art. 76", "art. 77", "art. 78", "art. 79", "art. 80", "art. 81", "art. 82", "art. 83", "art. 84", "art. 85", "art. 86", "art. 86 pkt 1", "art. 86 pkt 2", "art. 86 pkt 3", "art. 86 pkt 4", "art. 86 pkt 5", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99", "art. 100", "art. 101", "art. 101 pkt 1", "art. 101 pkt 2", "art. 101 pkt 3", "art. 101 pkt 4", "art. 101 pkt 5", "art. 101 pkt 6", "art. 101 pkt 7", "art. 102", "art. 103", "art. 104", "art. 105", "art. 106", "art. 107", "art. 108", "art. 109", "art. 110", "art. 111"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩]
  refs := [⟨144, 11⟩, ⟨144, 12⟩, ⟨144, 13⟩, ⟨144, 14⟩, ⟨144, 15⟩, ⟨144, 17⟩, ⟨144, 18⟩, ⟨144, 20⟩, ⟨144, 21⟩, ⟨144, 22⟩, ⟨144, 26⟩, ⟨144, 27⟩, ⟨144, 28⟩, ⟨144, 29⟩, ⟨144, 30⟩, ⟨144, 31⟩, ⟨145, 34⟩, ⟨58, 35⟩, ⟨145, 36⟩, ⟨144, 38⟩, ⟨144, 41⟩, ⟨144, 42⟩, ⟨144, 42⟩, ⟨144, 43⟩, ⟨144, 44⟩, ⟨144, 45⟩, ⟨144, 46⟩, ⟨144, 47⟩, ⟨144, 48⟩, ⟨53, 49⟩, ⟨144, 49⟩, ⟨144, 50⟩, ⟨144, 51⟩, ⟨144, 52⟩, ⟨144, 53⟩, ⟨144, 54⟩, ⟨144, 58⟩, ⟨76, 59⟩, ⟨144, 59⟩, ⟨144, 60⟩, ⟨144, 61⟩, ⟨39, 62⟩, ⟨71, 62⟩, ⟨74, 62⟩, ⟨82, 62⟩, ⟨144, 62⟩, ⟨39, 67⟩, ⟨74, 67⟩, ⟨144, 67⟩, ⟨144, 72⟩, ⟨144, 74⟩, ⟨144, 75⟩, ⟨144, 76⟩, ⟨144, 78⟩, ⟨144, 84⟩, ⟨144, 85⟩, ⟨144, 86⟩, ⟨144, 87⟩, ⟨144, 88⟩, ⟨144, 96⟩, ⟨144, 97⟩, ⟨144, 98⟩, ⟨144, 99⟩, ⟨144, 100⟩, ⟨144, 101⟩, ⟨144, 102⟩, ⟨144, 103⟩, ⟨144, 104⟩, ⟨144, 105⟩, ⟨144, 106⟩, ⟨144, 107⟩, ⟨144, 108⟩, ⟨144, 109⟩, ⟨144, 111⟩, ⟨144, 112⟩, ⟨144, 113⟩, ⟨144, 114⟩, ⟨144, 115⟩, ⟨144, 121⟩, ⟨144, 122⟩, ⟨144, 123⟩, ⟨144, 124⟩, ⟨144, 125⟩, ⟨144, 126⟩, ⟨144, 127⟩, ⟨144, 128⟩, ⟨144, 130⟩, ⟨144, 131⟩, ⟨144, 132⟩, ⟨144, 133⟩, ⟨144, 134⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152]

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

end PlLaw.Acts.DU_1936_282

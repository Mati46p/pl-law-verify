import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1985/142: Ustawa z dnia 10 lipca 1985 r. o przedsiębiorstwach mieszanych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1985_142
open PlLaw

def act : Act where
  eli := "DU/1985/142"
  title := "Ustawa z dnia 10 lipca 1985 r. o przedsiębiorstwach mieszanych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 3 pkt 1", "art. 1 ust. 3 pkt 2", "art. 1 ust. 3 pkt 3", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 5", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 16 ust. 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 1 pkt 3", "art. 21 ust. 1 pkt 4", "art. 21 ust. 1 pkt 5", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 23 pkt 4", "art. 23 pkt 5", "art. 23 pkt 6", "art. 23 pkt 7", "art. 23 pkt 8", "art. 23 pkt 9", "art. 23 pkt 10", "art. 23a", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 29", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 32", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 2", "art. 36 ust. 3", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 38", "art. 39", "art. 40", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 42", "art. 43", "art. 43 ust. 1", "art. 43 ust. 1 pkt 1", "art. 43 ust. 1 pkt 2", "art. 43 ust. 1 pkt 3", "art. 43 ust. 2", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 45", "art. 46", "art. 47", "art. 48", "art. 49"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩]
  refs := [⟨7, 2⟩, ⟨12, 2⟩, ⟨13, 2⟩, ⟨29, 14⟩, ⟨24, 17⟩, ⟨131, 19⟩, ⟨29, 20⟩, ⟨29, 21⟩, ⟨29, 26⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140]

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

end PlLaw.Acts.DU_1985_142

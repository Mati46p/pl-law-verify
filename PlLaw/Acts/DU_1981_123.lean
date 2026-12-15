import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1981/123: Ustawa z dnia 25 września 1981 r. o samorządzie załogi przedsiębiorstwa państwowego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2015/1543 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1981_123
open PlLaw

def act : Act where
  eli := "DU/1981/123"
  title := "Ustawa z dnia 25 września 1981 r. o samorządzie załogi przedsiębiorstwa państwowego."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 1 pkt 1", "art. 24 ust. 1 pkt 2", "art. 24 ust. 1 pkt 3", "art. 24 ust. 1 pkt 4", "art. 24 ust. 1 pkt 5", "art. 24 ust. 1 pkt 6", "art. 24 ust. 1 pkt 7", "art. 24 ust. 1 pkt 8", "art. 24 ust. 1 pkt 9", "art. 24 ust. 1 pkt 10", "art. 24 ust. 1 pkt 11", "art. 24 ust. 1 pkt 12", "art. 24 ust. 1 pkt 13", "art. 24 ust. 1 pkt 14", "art. 24 ust. 1 pkt 15", "art. 24 ust. 2", "art. 24 ust. 3", "art. 25", "art. 25 ust. 1", "art. 25 ust. 1a", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33 ust. 5", "art. 34", "art. 35", "art. 36", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 37 ust. 3", "art. 38", "art. 39", "art. 39 ust. 1", "art. 39 ust. 2", "art. 40", "art. 40 pkt 1", "art. 40 pkt 2", "art. 40 pkt 3", "art. 40 pkt 4", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 41 ust. 3", "art. 41 ust. 4", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44 ust. 3", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 45 ust. 3", "art. 46", "art. 47", "art. 47 ust. 1", "art. 47 ust. 2", "art. 48", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 50", "art. 50 ust. 1", "art. 50 ust. 2", "art. 51", "art. 51 ust. 1", "art. 51 ust. 2", "art. 51 ust. 3", "art. 51 ust. 4", "art. 52", "art. 53", "pkt 1", "pkt 2", "pkt 3", "pkt 4", "pkt 5", "pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩]
  refs := [⟨120, 14⟩, ⟨118, 39⟩, ⟨118, 45⟩, ⟨118, 48⟩, ⟨56, 52⟩, ⟨57, 52⟩, ⟨118, 52⟩, ⟨57, 55⟩, ⟨118, 55⟩, ⟨118, 56⟩, ⟨118, 57⟩, ⟨118, 58⟩, ⟨135, 69⟩, ⟨93, 90⟩, ⟨134, 90⟩, ⟨107, 132⟩, ⟨141, 132⟩, ⟨146, 137⟩, ⟨144, 152⟩]
  repealed := [82, 121]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173]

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

end PlLaw.Acts.DU_1981_123

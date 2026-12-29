import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1959/62: Ustawa z dnia 31 stycznia 1959 r. o cmentarzach i chowaniu zmarłych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1959_62
open PlLaw

def act : Act where
  eli := "DU/1959/62"
  title := "Ustawa z dnia 31 stycznia 1959 r. o cmentarzach i chowaniu zmarłych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 3", "art. 5 ust. 3 pkt 1", "art. 5 ust. 3 pkt 2", "art. 5 ust. 3 pkt 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 3a", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 6 pkt 1", "art. 9 ust. 6 pkt 2", "art. 9 ust. 6 pkt 3", "art. 9 ust. 6 pkt 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 2", "art. 10 ust. 2a", "art. 10 ust. 2a pkt 1", "art. 10 ust. 2a pkt 2", "art. 10 ust. 2a pkt 3", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 5a", "art. 10 ust. 6", "art. 10 ust. 7", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 3 pkt 1", "art. 11 ust. 3 pkt 2", "art. 11 ust. 3 pkt 3", "art. 11 ust. 3a", "art. 11 ust. 3a pkt 1", "art. 11 ust. 3a pkt 2", "art. 11 ust. 3a pkt 3", "art. 11 ust. 3b", "art. 11 ust. 3b pkt 1", "art. 11 ust. 3b pkt 2", "art. 11 ust. 3b pkt 3", "art. 11 ust. 3b pkt 4", "art. 11 ust. 3c", "art. 11 ust. 3c pkt 1", "art. 11 ust. 3c pkt 2", "art. 11 ust. 3c pkt 3", "art. 11 ust. 3c pkt 4", "art. 11 ust. 3c pkt 5", "art. 11 ust. 3c pkt 6", "art. 11 ust. 3c pkt 7", "art. 11 ust. 3d", "art. 11 ust. 3d pkt 1", "art. 11 ust. 3d pkt 2", "art. 11 ust. 3d pkt 3", "art. 11 ust. 3d pkt 3 lit. a", "art. 11 ust. 3d pkt 3 lit. b", "art. 11 ust. 3d pkt 3 lit. c", "art. 11 ust. 3e", "art. 11 ust. 4", "art. 11 ust. 4 pkt 1", "art. 11 ust. 4 pkt 2", "art. 11 ust. 4a", "art. 11 ust. 4b", "art. 11 ust. 4ba", "art. 11 ust. 4ba pkt 1", "art. 11 ust. 4ba pkt 2", "art. 11 ust. 4bb", "art. 11 ust. 4bc", "art. 11 ust. 4bc pkt 1", "art. 11 ust. 4bc pkt 2", "art. 11 ust. 4c", "art. 11 ust. 5", "art. 11 ust. 5a", "art. 11 ust. 5b", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 8", "art. 11 ust. 9", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 4 pkt 1", "art. 14 ust. 4 pkt 2", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 14 ust. 7 pkt 1", "art. 14 ust. 7 pkt 2", "art. 14 ust. 7 pkt 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 2", "art. 15 ust. 1 pkt 3", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 2", "art. 15a ust. 2 pkt 1", "art. 15a ust. 2 pkt 2", "art. 15a ust. 2 pkt 3", "art. 15a ust. 3", "art. 15a ust. 4", "art. 15a ust. 4 pkt 1", "art. 15a ust. 4 pkt 2", "art. 15a ust. 4 pkt 3", "art. 15a ust. 5", "art. 15a ust. 6", "art. 15a ust. 7", "art. 15a ust. 8", "art. 15a ust. 9", "art. 15a ust. 10", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20a", "art. 20a ust. 1", "art. 20a ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 23", "art. 24"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .art⟩, ⟨181, .ust⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩]
  refs := [⟨36, 26⟩, ⟨170, 34⟩, ⟨142, 47⟩, ⟨108, 56⟩, ⟨114, 56⟩, ⟨118, 56⟩, ⟨118, 56⟩, ⟨121, 56⟩, ⟨142, 56⟩, ⟨123, 62⟩, ⟨38, 111⟩]
  repealed := [9, 28, 120, 175]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196]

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

end PlLaw.Acts.DU_1959_62

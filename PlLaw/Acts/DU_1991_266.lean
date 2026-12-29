import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1991/266: Ustawa z dnia 14 czerwca 1991 r. o Krajowej Szkole Administracji Publicznej im. Prezydenta Rzeczypospolitej Polskiej Lecha Kaczyńskiego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1991_266
open PlLaw

def act : Act where
  eli := "DU/1991/266"
  title := "Ustawa z dnia 14 czerwca 1991 r. o Krajowej Szkole Administracji Publicznej im. Prezydenta Rzeczypospolitej Polskiej Lecha Kaczyńskiego"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 3a", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 1 ust. 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 3a ust. 3", "art. 3a ust. 4", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 2", "art. 3b ust. 3", "art. 3b ust. 4", "art. 3b ust. 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1a", "art. 6 ust. 1a pkt 1", "art. 6 ust. 1a pkt 2", "art. 6 ust. 1a pkt 2 lit. a", "art. 6 ust. 1a pkt 2 lit. b", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 1 pkt 1", "art. 6a ust. 1 pkt 2", "art. 6a ust. 1 pkt 3", "art. 6a ust. 2", "art. 6b", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7a", "art. 7a pkt 1", "art. 7a pkt 1 lit. a", "art. 7a pkt 1 lit. b", "art. 7a pkt 1 lit. c", "art. 7a pkt 2", "art. 7a pkt 2 lit. a", "art. 7a pkt 2 lit. b", "art. 7a pkt 2 lit. c", "art. 7a pkt 3", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 7b ust. 3", "art. 7b ust. 4", "art. 7b ust. 5", "art. 8", "art. 8a", "art. 8a pkt 1", "art. 8a pkt 2", "art. 8a pkt 3", "art. 8a pkt 4", "art. 8a pkt 5", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8c", "art. 8d", "art. 8d ust. 1", "art. 8d ust. 2", "art. 8e", "art. 8e ust. 1", "art. 8e ust. 2", "art. 8f", "art. 8f pkt 1", "art. 8f pkt 2", "art. 8f pkt 3", "art. 8f pkt 4", "art. 8f pkt 5", "art. 9", "art. 10"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .art⟩, ⟨107, .art⟩]
  refs := [⟨63, 35⟩, ⟨86, 58⟩, ⟨66, 61⟩]
  repealed := [52, 82, 87]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107]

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

end PlLaw.Acts.DU_1991_266

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1978/130: Ustawa z dnia 21 grudnia 1978 r. o odznakach i mundurach. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1978_130
open PlLaw

def act : Act where
  eli := "DU/1978/130"
  title := "Ustawa z dnia 21 grudnia 1978 r. o odznakach i mundurach."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 1 lit. a", "art. 2 ust. 1 pkt 1 lit. b", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 2", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 2a ust. 3 pkt 1", "art. 2a ust. 3 pkt 2", "art. 2a ust. 3 pkt 3", "art. 2a ust. 4", "art. 2a ust. 5", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6a", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 11a ust. 2 pkt 1", "art. 11a ust. 2 pkt 2", "art. 11a ust. 3", "art. 11a ust. 4", "art. 11a ust. 4 pkt 1", "art. 11a ust. 4 pkt 1 lit. a", "art. 11a ust. 4 pkt 1 lit. b", "art. 11a ust. 4 pkt 1 lit. c", "art. 11a ust. 4 pkt 1 lit. d", "art. 11a ust. 4 pkt 1 lit. e", "art. 11a ust. 4 pkt 2", "art. 11a ust. 4 pkt 3", "art. 11a ust. 4 pkt 3 lit. a", "art. 11a ust. 4 pkt 3 lit. b", "art. 11b", "art. 11b pkt 1", "art. 11b pkt 2", "art. 11b pkt 3", "art. 11b pkt 4", "art. 11b pkt 5", "art. 11b pkt 6", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 3", "art. 14", "art. 15", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .art⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩]
  refs := [⟨13, 19⟩, ⟨56, 40⟩, ⟨79, 77⟩]
  repealed := [29, 34, 35, 36]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81]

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

end PlLaw.Acts.DU_1978_130

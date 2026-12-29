import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1994/537: Ustawa z dnia 2 września 1994 r. o świadczeniu pieniężnym i uprawnieniach przysługujących żołnierzom zastępczej służby wojskowej przymusowo zatrudnianym w kopalniach węgla, kamieniołomach, zakładach rud uranu i batalionach budowlanych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1994_537
open PlLaw

def act : Act where
  eli := "DU/1994/537"
  title := "Ustawa z dnia 2 września 1994 r. o świadczeniu pieniężnym i uprawnieniach przysługujących żołnierzom zastępczej służby wojskowej przymusowo zatrudnianym w kopalniach węgla, kamieniołomach, zakładach rud uranu i batalionach budowlanych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 2a ust. 4", "art. 2b", "art. 2b ust. 1", "art. 2b ust. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 1 pkt 1", "art. 5a ust. 1 pkt 2", "art. 5a ust. 1 pkt 3", "art. 5a ust. 2", "art. 5a ust. 3", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 2 pkt 1", "art. 7a ust. 2 pkt 2", "art. 7a ust. 3", "art. 7a ust. 3 pkt 1", "art. 7a ust. 3 pkt 2", "art. 7a ust. 4", "art. 7a ust. 4 pkt 1", "art. 7a ust. 4 pkt 2", "art. 7a ust. 4 pkt 3", "art. 7a ust. 5", "art. 7a ust. 5 pkt 1", "art. 7a ust. 5 pkt 2", "art. 7a ust. 6", "art. 7a ust. 7", "art. 7a ust. 8", "art. 7a ust. 9", "art. 7a ust. 10", "art. 7a ust. 11", "art. 7a ust. 12", "art. 7a ust. 12 pkt 1", "art. 7a ust. 12 pkt 2", "art. 7a ust. 12 pkt 3", "art. 7a ust. 12 pkt 4", "art. 7a ust. 12 pkt 5", "art. 7a ust. 13", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 7b ust. 3", "art. 7c", "art. 7d", "art. 8", "art. 9"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩]
  refs := [⟨14, 1⟩, ⟨15, 1⟩, ⟨19, 1⟩, ⟨25, 1⟩, ⟨26, 1⟩, ⟨32, 1⟩, ⟨42, 1⟩, ⟨44, 1⟩, ⟨45, 1⟩, ⟨46, 1⟩, ⟨47, 1⟩, ⟨49, 1⟩, ⟨81, 1⟩, ⟨36, 2⟩, ⟨22, 32⟩, ⟨40, 32⟩]
  repealed := [6]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83]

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

end PlLaw.Acts.DU_1994_537

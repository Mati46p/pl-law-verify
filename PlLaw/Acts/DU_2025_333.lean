import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/333: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 14 marca 2025 r. zmieniające rozporządzenie w sprawie szczegółowych warunków i szczegółowego trybu przyznawania i wypłaty płatności w ramach schematów na rzecz klimatu i środowiska w ramach Planu Strategicznego dla Wspólnej Polityki Rolnej na lata 2023-2027 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_333
open PlLaw

def act : Act where
  eli := "DU/2025/333"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 14 marca 2025 r. zmieniające rozporządzenie w sprawie szczegółowych warunków i szczegółowego trybu przyznawania i wypłaty płatności w ramach schematów na rzecz klimatu i środowiska w ramach Planu Strategicznego dla Wspólnej Polityki Rolnej na lata 2023-2027"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 10", "ust. 1 pkt 10 lit. a", "ust. 1 pkt 10 lit. b", "ust. 1 pkt 10 lit. c", "ust. 1 pkt 10 lit. d", "ust. 1 pkt 10 lit. e", "ust. 1 pkt 10 lit. f", "ust. 1 pkt 10 lit. g", "ust. 1 pkt 11", "ust. 1 pkt 11 lit. a", "ust. 1 pkt 11 lit. b", "ust. 1 pkt 12", "ust. 1 pkt 12 lit. a", "ust. 1 pkt 12 lit. b", "ust. 1 pkt 12 lit. c", "ust. 1 pkt 12 lit. d", "ust. 1 pkt 12 lit. e", "ust. 1 pkt 12 lit. f", "ust. 1 pkt 12 lit. g", "ust. 1 pkt 13", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 16", "ust. 1 pkt 17", "ust. 1 pkt 18", "ust. 1 pkt 18 lit. a", "ust. 1 pkt 18 lit. b", "ust. 1 pkt 19", "ust. 1 pkt 19 lit. a", "ust. 1 pkt 19 lit. b", "ust. 1 pkt 19 lit. c", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 21 lit. a", "ust. 1 pkt 21 lit. b", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 7 lit. a", "ust. 1 pkt 7 lit. b", "ust. 1 pkt 7 lit. c", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 3", "ust. 4"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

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

end PlLaw.Acts.DU_2025_333

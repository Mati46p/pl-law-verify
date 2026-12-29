import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/1372: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 29 października 2010 r. zmieniające rozporządzenie w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania "Modernizacja gospodarstw rolnych" objętego Programem Rozwoju Obszarów Wiejskich na lata 2007-2013 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2010_1372
open PlLaw

def act : Act where
  eli := "DU/2010/1372"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 29 października 2010 r. zmieniające rozporządzenie w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania \"Modernizacja gospodarstw rolnych\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2007-2013"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 1 lit. d", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 11 lit. a", "ust. 1 pkt 11 lit. b", "ust. 1 pkt 11 lit. c", "ust. 1 pkt 12", "ust. 1 pkt 12 lit. a", "ust. 1 pkt 12 lit. b", "ust. 1 pkt 13", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 15 lit. a", "ust. 1 pkt 15 lit. b", "ust. 1 pkt 16", "ust. 1 pkt 17", "ust. 1 pkt 17 lit. a", "ust. 1 pkt 17 lit. b", "ust. 1 pkt 17 lit. c", "ust. 1 pkt 18", "ust. 1 pkt 19", "ust. 1 pkt 19 lit. a", "ust. 1 pkt 19 lit. b", "ust. 1 pkt 2", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 22", "ust. 1 pkt 23", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 5 lit. a", "ust. 1 pkt 5 lit. b", "ust. 1 pkt 6", "ust. 1 pkt 6 lit. a", "ust. 1 pkt 6 lit. b", "ust. 1 pkt 6 lit. c", "ust. 1 pkt 6 lit. d", "ust. 1 pkt 6 lit. e", "ust. 1 pkt 6 lit. f", "ust. 1 pkt 6 lit. g", "ust. 1 pkt 6 lit. h", "ust. 1 pkt 7", "ust. 1 pkt 7 lit. a", "ust. 1 pkt 7 lit. b", "ust. 1 pkt 7 lit. c", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 2", "ust. 3", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 5"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩]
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

end PlLaw.Acts.DU_2010_1372

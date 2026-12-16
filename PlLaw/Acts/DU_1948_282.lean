import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1948/282: Rozporządzenie Ministrów: Administracji Publicznej i Ziem Odzyskanych z dnia 4 sierpnia 1948 r. wydane w porozumieniu z Ministrami: Obrony Narodowej, Bezpieczeństwa Publicznego, Skarbu oraz Pracy i Opieki Społecznej o wysokości zasiłków dziennych dla rodzin żołnierzy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1948_282
open PlLaw

def act : Act where
  eli := "DU/1948/282"
  title := "Rozporządzenie Ministrów: Administracji Publicznej i Ziem Odzyskanych z dnia 4 sierpnia 1948 r. wydane w porozumieniu z Ministrami: Obrony Narodowej, Bezpieczeństwa Publicznego, Skarbu oraz Pracy i Opieki Społecznej o wysokości zasiłków dziennych dla rodzin żołnierzy."
  addrs := #["lit. a", "lit. b", "lit. c", "lit. d", "ust. 1", "ust. 2", "ust. 4", "art. 14 lit. a", "art. 14 lit. b", "art. 14 lit. e", "art. 14 lit. d"]
  units := [⟨0, .lit⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩]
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
def faults : List Ref := [⟨0, 7⟩, ⟨1, 8⟩, ⟨2, 9⟩, ⟨3, 10⟩]
-- usterka: lit. a -> art. 14 ust. 1 lit. a
-- usterka: lit. b -> art. 14 ust. 1 lit. b
-- usterka: lit. c -> art. 14 ust. 1 lit. e
-- usterka: lit. d -> art. 14 ust. 1 lit. d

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1948_282

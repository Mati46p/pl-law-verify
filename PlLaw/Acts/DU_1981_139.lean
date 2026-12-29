import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1981/139: Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 13 października 1981 r. w sprawie zmiany granic miasta Szczawnicy-Krościenka w województwie nowosądeckim oraz utworzenia, zmiany granic i nazw niektórych gmin, a także ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: bialskopodlaskim, częstochowskim, gdańskim, katowickim, lubelskim, nowosądeckim, ostrołęckim, rzeszowskim, tarnobrzeskim, tarnowskim, włocławskim, wrocławskim i zamojskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1981_139
open PlLaw

def act : Act where
  eli := "DU/1981/139"
  title := "Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 13 października 1981 r. w sprawie zmiany granic miasta Szczawnicy-Krościenka w województwie nowosądeckim oraz utworzenia, zmiany granic i nazw niektórych gmin, a także ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: bialskopodlaskim, częstochowskim, gdańskim, katowickim, lubelskim, nowosądeckim, ostrołęckim, rzeszowskim, tarnobrzeskim, tarnowskim, włocławskim, wrocławskim i zamojskim."
  addrs := #["pkt 2", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 4", "pkt 4 lit. b", "pkt 5", "pkt 6", "pkt 6 lit. a", "pkt 6 lit. b", "pkt 6 lit. c", "pkt 6 lit. d", "pkt 6 lit. e", "pkt 6 lit. f", "pkt 7", "pkt 7 lit. a", "pkt 7 lit. b", "ust. 5", "ust. 7"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .ust⟩, ⟨18, .ust⟩]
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

end PlLaw.Acts.DU_1981_139

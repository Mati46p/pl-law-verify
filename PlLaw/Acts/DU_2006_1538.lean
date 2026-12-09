import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1538: Ustawa z dnia 18 października 2006 r. o nadaniu nowej nazwy Politechnice Śląskiej im. Wincentego Pstrowskiego w Gliwicach (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2006_1538
open PlLaw

def act : Act where
  eli := "DU/2006/1538"
  title := "Ustawa z dnia 18 października 2006 r. o nadaniu nowej nazwy Politechnice Śląskiej im. Wincentego Pstrowskiego w Gliwicach"
  addrs := #["art. 1", "art. 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2006_1538

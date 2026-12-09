import PlLaw.Ext

/-! DU/1997/1083: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_1083
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/554"⟩, ⟨1, "DU/1997/556"⟩, ⟨2, "DU/1997/557"⟩, ⟨3, "DU/1997/738"⟩, ⟨4, "DU/1997/926"⟩, ⟨5, "DU/1997/944"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := by decide +kernel

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := by decide +kernel

end PlLaw.ExtActs.DU_1997_1083

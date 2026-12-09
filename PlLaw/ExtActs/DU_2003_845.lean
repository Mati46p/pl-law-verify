import PlLaw.Ext

/-! DU/2003/845: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_845
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1801" => .obowiazujacy
  | "DU/2002/1266" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/204"⟩, ⟨0, "DU/2002/691"⟩, ⟨0, "DU/2002/1266"⟩, ⟨0, "DU/2002/1271"⟩, ⟨37, "DU/2001/1383"⟩, ⟨37, "DU/2001/1801"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := by decide +kernel

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := by decide +kernel

end PlLaw.ExtActs.DU_2003_845

import PlLaw.Ext

/-! DU/2006/127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2004/145" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/288" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2005/188" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2005/68" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2004/287"⟩, ⟨13, "DU/1960/168"⟩, ⟨173, "DU/2004/625"⟩, ⟨190, "DU/2004/287"⟩, ⟨194, "DU/2004/625"⟩, ⟨194, "DU/2005/188"⟩, ⟨237, "DU/2005/188"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨173, "DU/2003/1590"⟩, ⟨189, "DU/2004/145"⟩, ⟨194, "DU/2005/289"⟩, ⟨224, "DU/2004/1807"⟩, ⟨237, "DU/2004/288"⟩, ⟨237, "DU/2005/68"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_127

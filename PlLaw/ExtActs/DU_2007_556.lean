import PlLaw.Ext

/-! DU/2007/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/96" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2441" => .uchylony
  | "DU/2004/896" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2002/1360"⟩, ⟨5, "DU/2001/636"⟩, ⟨22, "DU/2005/565"⟩, ⟨23, "DU/1997/602"⟩, ⟨39, "DU/2002/1360"⟩, ⟨54, "DU/2002/1360"⟩, ⟨106, "DU/2002/1360"⟩, ⟨111, "DU/2002/1360"⟩, ⟨112, "DU/2002/1360"⟩, ⟨121, "DU/2002/1360"⟩, ⟨125, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2004/2087"⟩, ⟨5, "DU/2004/2441"⟩, ⟨10, "DU/2004/1800"⟩, ⟨13, "DU/2004/1800"⟩, ⟨22, "DU/2004/896"⟩, ⟨23, "DU/2005/908"⟩, ⟨114, "DU/2004/1800"⟩, ⟨128, "DU/2005/1947"⟩, ⟨128, "DU/1994/96"⟩, ⟨129, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_556

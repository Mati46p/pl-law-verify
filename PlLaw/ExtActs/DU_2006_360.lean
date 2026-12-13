import PlLaw.Ext

/-! DU/2006/360: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_360
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/982" => .uchylony
  | "DU/2004/2532" => .uchylony
  | "DU/2005/954" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨79, "DU/1991/335"⟩, ⟨84, "DU/2002/558"⟩, ⟨84, "DU/2002/676"⟩, ⟨91, "DU/2001/811"⟩, ⟨96, "DU/2001/1085"⟩, ⟨97, "DU/2005/954"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨79, "DU/2002/982"⟩, ⟨85, "DU/2004/2532"⟩, ⟨85, "DU/2000/960"⟩, ⟨88, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_360

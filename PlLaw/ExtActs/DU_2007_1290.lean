import PlLaw.Ext

/-! DU/2007/1290: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1290
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/408" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1076" => .obowiazujacy
  | "DU/2007/1172" => .obowiazujacy
  | "DU/2007/1240" => .obowiazujacy
  | "DU/2007/430" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1076"⟩, ⟨0, "DU/2007/430"⟩, ⟨11, "DU/2007/849"⟩, ⟨11, "DU/2007/1172"⟩, ⟨11, "DU/2007/1240"⟩, ⟨15, "DU/2004/2135"⟩, ⟨16, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2007/89"⟩, ⟨11, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1290

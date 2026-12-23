import PlLaw.Ext

/-! DU/1997/661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/174" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨63, "DU/1996/110"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/408"⟩, ⟨48, "DU/1985/170"⟩, ⟨49, "DU/1990/385"⟩, ⟨56, "DU/1990/506"⟩, ⟨57, "DU/1991/422"⟩, ⟨58, "DU/1993/250"⟩, ⟨59, "DU/1995/474"⟩, ⟨60, "DU/1995/682"⟩, ⟨75, "DU/1997/153"⟩, ⟨87, "DU/1991/408"⟩, ⟨88, "DU/1949/174"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_661

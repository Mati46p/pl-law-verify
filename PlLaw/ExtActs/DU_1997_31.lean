import PlLaw.Ext

/-! DU/1997/31: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_31
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/43" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1969/94" => .uchylony
  | "DU/1969/96" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/445" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1985/60"⟩, ⟨15, "DU/1990/461"⟩, ⟨16, "DU/1995/433"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1961/43"⟩, ⟨4, "DU/1967/220"⟩, ⟨5, "DU/1969/94"⟩, ⟨6, "DU/1969/96"⟩, ⟨11, "DU/1989/445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_31

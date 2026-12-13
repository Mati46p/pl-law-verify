import PlLaw.Ext

/-! DU/2015/529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1415" => .uchylony
  | "DU/2014/1815" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2015/144" => .uchylony
  | "DU/2015/355" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1990/179"⟩, ⟨12, "DU/2014/1822"⟩, ⟨12, "DU/1990/462"⟩, ⟨13, "DU/2002/1301"⟩, ⟨16, "DU/2014/1822"⟩, ⟨16, "DU/2010/523"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/144"⟩, ⟨0, "DU/1967/220"⟩, ⟨11, "DU/2015/355"⟩, ⟨12, "DU/2014/1402"⟩, ⟨13, "DU/2014/1815"⟩, ⟨16, "DU/2014/1415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_529

import PlLaw.Ext

/-! DU/1994/17: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_17
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/344" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/447" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/201" => .uchylony
  | "DU/1993/202" => .uchylony
  | "DU/1993/21" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨107, "DU/1992/85"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/155"⟩, ⟨0, "DU/1991/447"⟩, ⟨0, "DU/1993/202"⟩, ⟨104, "DU/1990/344"⟩, ⟨104, "DU/1993/21"⟩, ⟨104, "DU/1993/201"⟩, ⟨107, "DU/1991/480"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_17

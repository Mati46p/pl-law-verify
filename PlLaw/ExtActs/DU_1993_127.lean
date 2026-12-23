import PlLaw.Ext

/-! DU/1993/127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1972/338" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1991/1" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/341" => .uchylony
  | "DU/1992/361" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨55, "DU/1992/86"⟩, ⟨106, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨92, "DU/1972/338"⟩, ⟨96, "DU/1982/55"⟩, ⟨101, "DU/1991/201"⟩, ⟨102, "DU/1980/111"⟩, ⟨105, "DU/1988/324"⟩, ⟨114, "DU/1989/21"⟩, ⟨115, "DU/1982/289"⟩, ⟨116, "DU/1991/1"⟩, ⟨121, "DU/1992/361"⟩, ⟨124, "DU/1992/341"⟩, ⟨125, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_127

import PlLaw.Ext

/-! DU/1993/211: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_211
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1926/559" => .uchylony
  | "DU/1930/467" => .uchylony
  | "DU/1953/144" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1993/68" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/1964/93"⟩, ⟨93, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨93, "DU/1953/144"⟩, ⟨93, "DU/1988/324"⟩, ⟨94, "DU/1991/452"⟩, ⟨94, "DU/1993/68"⟩, ⟨100, "DU/1930/467"⟩, ⟨100, "DU/1926/559"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_211

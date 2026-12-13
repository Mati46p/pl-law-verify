import PlLaw.Ext

/-! DU/1994/414: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_414
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/229" => .uchylony
  | "DU/1981/57" => .uchylony
  | "DU/1983/200" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1987/124" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨352, "DU/1964/93"⟩, ⟨507, "DU/1960/168"⟩, ⟨651, "DU/1991/351"⟩, ⟨653, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨651, "DU/1994/96"⟩, ⟨653, "DU/1974/229"⟩, ⟨653, "DU/1981/57"⟩, ⟨653, "DU/1983/200"⟩, ⟨653, "DU/1984/185"⟩, ⟨653, "DU/1987/124"⟩, ⟨653, "DU/1988/324"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_414

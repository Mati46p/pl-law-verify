import PlLaw.Ext

/-! DU/1989/178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1970/134" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1980/82" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1981/99" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/185" => .uchylony
  | "DU/1983/297" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/283" => .uchylony
  | "DU/1985/98" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨62, "DU/1981/101"⟩, ⟨88, "DU/1982/214"⟩, ⟨96, "DU/1983/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/1970/134"⟩, ⟨25, "DU/1974/84"⟩, ⟨26, "DU/1980/82"⟩, ⟨43, "DU/1981/23"⟩, ⟨68, "DU/1981/99"⟩, ⟨95, "DU/1982/271"⟩, ⟨105, "DU/1983/185"⟩, ⟨116, "DU/1983/297"⟩, ⟨126, "DU/1984/185"⟩, ⟨127, "DU/1984/283"⟩, ⟨132, "DU/1985/98"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_178

import PlLaw.Ext

/-! DU/1986/226: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1986_226
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/49" => .uchylony
  | "DU/1972/77" => .uchylony
  | "DU/1982/51" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/200" => .uchylony
  | "DU/1983/318" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1985/174" => .obowiazujacy
  | "DU/1985/261" => .uchylony
  | "DU/1985/297" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1986/44" => .uchylony
  | "DU/1986/45" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/174"⟩, ⟨93, "DU/1985/174"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/51"⟩, ⟨0, "DU/1983/318"⟩, ⟨16, "DU/1985/261"⟩, ⟨16, "DU/1982/52"⟩, ⟨44, "DU/1986/44"⟩, ⟨44, "DU/1986/192"⟩, ⟨44, "DU/1982/54"⟩, ⟨50, "DU/1986/45"⟩, ⟨50, "DU/1986/192"⟩, ⟨50, "DU/1982/55"⟩, ⟨68, "DU/1984/185"⟩, ⟨74, "DU/1984/186"⟩, ⟨84, "DU/1985/297"⟩, ⟨91, "DU/1964/49"⟩, ⟨91, "DU/1972/77"⟩, ⟨91, "DU/1983/200"⟩, ⟨93, "DU/1982/51"⟩, ⟨93, "DU/1983/318"⟩, ⟨95, "DU/1985/261"⟩, ⟨96, "DU/1986/45"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1986_226

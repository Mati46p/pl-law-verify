import PlLaw.Ext

/-! DU/2015/1255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2024/928" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2024/928"⟩, ⟨43, "DU/1964/296"⟩, ⟨46, "DU/2001/1070"⟩, ⟨46, "DU/1964/296"⟩, ⟨86, "DU/1951/28"⟩, ⟨91, "DU/2003/873"⟩, ⟨93, "DU/2011/1243"⟩, ⟨139, "DU/2003/873"⟩, ⟨158, "DU/2003/873"⟩, ⟨159, "DU/2003/873"⟩, ⟨162, "DU/2003/873"⟩, ⟨182, "DU/1989/104"⟩, ⟨249, "DU/2003/873"⟩, ⟨250, "DU/2003/873"⟩, ⟨278, "DU/1974/141"⟩, ⟨283, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1255

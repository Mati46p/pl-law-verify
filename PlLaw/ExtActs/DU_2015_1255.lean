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
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2024/928" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2024/928"⟩, ⟨39, "DU/1964/296"⟩, ⟨42, "DU/2001/1070"⟩, ⟨42, "DU/1964/296"⟩, ⟨79, "DU/1951/28"⟩, ⟨82, "DU/2003/873"⟩, ⟨83, "DU/2011/1243"⟩, ⟨147, "DU/2003/873"⟩, ⟨150, "DU/2003/873"⟩, ⟨171, "DU/1989/104"⟩, ⟨239, "DU/2003/873"⟩, ⟨240, "DU/2003/873"⟩, ⟨268, "DU/1974/141"⟩, ⟨273, "DU/2009/1240"⟩, ⟨297, "DU/2015/1255"⟩, ⟨299, "DU/2015/1255"⟩, ⟨301, "DU/1997/555"⟩, ⟨301, "DU/2025/1166"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1255

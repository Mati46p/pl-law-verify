import PlLaw.Ext

/-! DU/2002/1145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1970/245" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1993/250" => .uchylony
  | "DU/1993/251" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/471" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/84" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1971/114"⟩, ⟨23, "DU/1985/49"⟩, ⟨26, "DU/1997/593"⟩, ⟨27, "DU/1997/943"⟩, ⟨28, "DU/2001/18"⟩, ⟨29, "DU/2001/25"⟩, ⟨30, "DU/2001/44"⟩, ⟨36, "DU/2001/471"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/634"⟩, ⟨24, "DU/1993/250"⟩, ⟨25, "DU/1993/251"⟩, ⟨35, "DU/2001/84"⟩, ⟨39, "DU/1970/245"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1145

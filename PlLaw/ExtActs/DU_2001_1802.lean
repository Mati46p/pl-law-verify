import PlLaw.Ext

/-! DU/2001/1802: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1802
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/18" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2001/813" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/348"⟩, ⟨6, "DU/1997/604"⟩, ⟨16, "DU/2000/136"⟩, ⟨26, "DU/2000/948"⟩, ⟨27, "DU/2001/27"⟩, ⟨39, "DU/2001/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/18"⟩, ⟨11, "DU/1998/1112"⟩, ⟨17, "DU/2000/852"⟩, ⟨40, "DU/2001/499"⟩, ⟨46, "DU/2001/804"⟩, ⟨49, "DU/2001/813"⟩, ⟨52, "DU/1997/538"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1802

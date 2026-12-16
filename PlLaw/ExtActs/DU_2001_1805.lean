import PlLaw.Ext

/-! DU/2001/1805: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1805
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1354" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/538" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/717"⟩, ⟨0, "DU/1999/1152"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/1127"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/301"⟩, ⟨0, "DU/2001/538"⟩, ⟨0, "DU/2001/1075"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1405"⟩, ⟨0, "DU/1974/141"⟩, ⟨17, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨0, "DU/2000/489"⟩, ⟨0, "DU/2001/84"⟩, ⟨0, "DU/2001/1354"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1805

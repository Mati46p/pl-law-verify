import PlLaw.Ext

/-! DU/2001/1545: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1545
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2011/1368"⟩, ⟨39, "DU/2018/1137"⟩, ⟨78, "DU/2018/1137"⟩, ⟨111, "DU/2007/1170"⟩, ⟨167, "DU/2018/1137"⟩, ⟨168, "DU/2007/1170"⟩, ⟨254, "DU/2012/1068"⟩, ⟨303, "DU/2018/649"⟩, ⟨375, "DU/1964/296"⟩, ⟨1054, "DU/1991/131"⟩, ⟨1090, "DU/1964/296"⟩, ⟨1253, "DU/1964/296"⟩, ⟨1279, "DU/1964/296"⟩, ⟨1287, "DU/1964/296"⟩, ⟨1303, "DU/1964/296"⟩, ⟨1314, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1545

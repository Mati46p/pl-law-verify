import PlLaw.Ext

/-! DU/2021/1642: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1642
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1200"⟩, ⟨49, "DU/2009/1070"⟩, ⟨77, "DU/1997/348"⟩, ⟨80, "DU/2001/627"⟩, ⟨83, "DU/2006/1199"⟩, ⟨86, "DU/2007/343"⟩, ⟨87, "DU/2021/234"⟩, ⟨88, "DU/2021/694"⟩, ⟨89, "DU/2021/1093"⟩, ⟨124, "DU/1997/348"⟩, ⟨124, "DU/2007/343"⟩, ⟨124, "DU/2021/234"⟩, ⟨124, "DU/2021/1093"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1642

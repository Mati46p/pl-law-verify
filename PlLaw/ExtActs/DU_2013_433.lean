import PlLaw.Ext

/-! DU/2013/433: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_433
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1439" => .uchylony
  | "DU/2010/1384" => .uchylony
  | "DU/2012/931" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1539"⟩, ⟨71, "DU/2012/951"⟩, ⟨71, "DU/1994/627"⟩, ⟨75, "DU/2000/1037"⟩, ⟨79, "DU/2004/1546"⟩, ⟨83, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1439"⟩, ⟨71, "DU/2012/931"⟩, ⟨72, "DU/2001/1300"⟩, ⟨72, "DU/1995/420"⟩, ⟨83, "DU/2010/1384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_433

import PlLaw.Ext

/-! DU/2005/719: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_719
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/447" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/2276" => .obowiazujacy
  | "DU/2003/408" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/447" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1997/939"⟩, ⟨18, "DU/2004/870"⟩, ⟨18, "DU/2004/959"⟩, ⟨26, "DU/2000/1099"⟩, ⟨27, "DU/2000/1099"⟩, ⟨29, "DU/2004/1546"⟩, ⟨34, "DU/2000/1037"⟩, ⟨34, "DU/2001/1117"⟩, ⟨34, "DU/2003/408"⟩, ⟨34, "DU/2003/2276"⟩, ⟨45, "DU/2000/1037"⟩, ⟨61, "DU/2000/1037"⟩, ⟨136, "DU/2000/1037"⟩, ⟨298, "DU/1966/151"⟩, ⟨315, "DU/1997/939"⟩, ⟨328, "DU/2000/1099"⟩, ⟨329, "DU/2001/1351"⟩, ⟨330, "DU/2004/870"⟩, ⟨330, "DU/2004/959"⟩, ⟨330, "DU/2005/447"⟩, ⟨361, "DU/2003/1153"⟩, ⟨364, "DU/2004/871"⟩, ⟨365, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2002/665"⟩, ⟨18, "DU/2002/1385"⟩, ⟨20, "DU/2003/1151"⟩, ⟨23, "DU/2002/447"⟩, ⟨23, "DU/1997/754"⟩, ⟨298, "DU/2002/968"⟩, ⟨301, "DU/2002/447"⟩, ⟨301, "DU/1997/754"⟩, ⟨315, "DU/2002/665"⟩, ⟨330, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_719

import PlLaw.Ext

/-! DU/2018/1115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1410"⟩, ⟨18, "DU/2001/1381"⟩, ⟨19, "DU/2009/417"⟩, ⟨59, "DU/2001/1198"⟩, ⟨112, "DU/2016/904"⟩, ⟨128, "DU/2004/2135"⟩, ⟨137, "DU/2009/417"⟩, ⟨137, "DU/1997/152"⟩, ⟨138, "DU/2011/1240"⟩, ⟨142, "DU/2006/1410"⟩, ⟨146, "DU/2011/1241"⟩, ⟨147, "DU/2006/1410"⟩, ⟨150, "DU/2006/1410"⟩, ⟨154, "DU/2013/1635"⟩, ⟨172, "DU/2013/1635"⟩, ⟨182, "DU/2013/1635"⟩, ⟨185, "DU/2011/654"⟩, ⟨230, "DU/2018/646"⟩, ⟨247, "DU/2006/1410"⟩, ⟨356, "DU/2004/2135"⟩, ⟨356, "DU/2013/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨134, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1115

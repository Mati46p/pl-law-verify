import PlLaw.Ext

/-! DU/2010/226: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_226
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1316" => .obowiazujacy
  | "DU/2009/1439" => .uchylony
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/66" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2010/66"⟩, ⟨5, "DU/1997/939"⟩, ⟨6, "DU/1997/939"⟩, ⟨7, "DU/1997/939"⟩, ⟨8, "DU/2009/1241"⟩, ⟨8, "DU/2009/1316"⟩, ⟨8, "DU/1997/939"⟩, ⟨14, "DU/2000/1037"⟩, ⟨17, "DU/1997/939"⟩, ⟨35, "DU/1997/939"⟩, ⟨49, "DU/2000/1037"⟩, ⟨64, "DU/2000/1037"⟩, ⟨66, "DU/1996/561"⟩, ⟨72, "DU/2000/1037"⟩, ⟨81, "DU/1997/484"⟩, ⟨86, "DU/2000/1037"⟩, ⟨88, "DU/1960/168"⟩, ⟨90, "DU/1997/939"⟩, ⟨90, "DU/2005/1539"⟩, ⟨118, "DU/2009/1240"⟩, ⟨118, "DU/2010/146"⟩, ⟨120, "DU/2009/1240"⟩, ⟨128, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2002/665"⟩, ⟨5, "DU/2003/1151"⟩, ⟨7, "DU/2003/1151"⟩, ⟨8, "DU/2009/1223"⟩, ⟨66, "DU/2002/1397"⟩, ⟨81, "DU/2003/1689"⟩, ⟨88, "DU/2000/1071"⟩, ⟨90, "DU/2009/1439"⟩, ⟨128, "DU/2002/665"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_226

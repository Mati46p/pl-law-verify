import PlLaw.Ext

/-! DU/2007/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2681" => .uchylony
  | "DU/2005/1019" => .uchylony
  | "DU/2005/113" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1191" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/162" => .obowiazujacy
  | "DU/2007/288" => .obowiazujacy
  | "DU/2007/571" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2007/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/162"⟩, ⟨0, "DU/2007/288"⟩, ⟨0, "DU/2007/571"⟩, ⟨80, "DU/1964/296"⟩, ⟨86, "DU/2005/113"⟩, ⟨86, "DU/2006/708"⟩, ⟨86, "DU/2006/711"⟩, ⟨86, "DU/1995/702"⟩, ⟨87, "DU/1997/926"⟩, ⟨88, "DU/1997/939"⟩, ⟨89, "DU/2007/95"⟩, ⟨89, "DU/2007/125"⟩, ⟨89, "DU/1998/887"⟩, ⟨92, "DU/2005/1537"⟩, ⟨92, "DU/2005/1538"⟩, ⟨92, "DU/2006/1119"⟩, ⟨92, "DU/2000/1099"⟩, ⟨94, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1191"⟩, ⟨0, "DU/1997/882"⟩, ⟨86, "DU/2004/2681"⟩, ⟨87, "DU/2005/60"⟩, ⟨88, "DU/2002/665"⟩, ⟨89, "DU/2007/74"⟩, ⟨92, "DU/2005/1019"⟩, ⟨93, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_769

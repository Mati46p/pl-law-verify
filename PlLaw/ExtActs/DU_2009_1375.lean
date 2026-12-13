import PlLaw.Ext

/-! DU/2009/1375: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1375
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/2199" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2006/1584" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/232" => .uchylony
  | "DU/2007/424" => .uchylony
  | "DU/2007/425" => .uchylony
  | "DU/2008/1344" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/39" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/459" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨66, "DU/1996/350"⟩, ⟨67, "DU/1997/555"⟩, ⟨68, "DU/1997/738"⟩, ⟨75, "DU/2008/1458"⟩, ⟨75, "DU/1997/679"⟩, ⟨78, "DU/1998/1125"⟩, ⟨83, "DU/1998/1016"⟩, ⟨93, "DU/2001/1070"⟩, ⟨94, "DU/2008/1344"⟩, ⟨94, "DU/2008/1651"⟩, ⟨94, "DU/2001/1148"⟩, ⟨95, "DU/2002/1270"⟩, ⟨98, "DU/2006/1592"⟩, ⟨99, "DU/2009/157"⟩, ⟨99, "DU/2009/459"⟩, ⟨121, "DU/2001/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/39"⟩, ⟨0, "DU/1985/138"⟩, ⟨66, "DU/2003/2199"⟩, ⟨68, "DU/2007/232"⟩, ⟨72, "DU/1997/643"⟩, ⟨75, "DU/2006/1584"⟩, ⟨83, "DU/2007/424"⟩, ⟨92, "DU/2005/1631"⟩, ⟨92, "DU/1999/95"⟩, ⟨94, "DU/2008/848"⟩, ⟨96, "DU/2002/2052"⟩, ⟨97, "DU/2003/424"⟩, ⟨98, "DU/2007/425"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1375

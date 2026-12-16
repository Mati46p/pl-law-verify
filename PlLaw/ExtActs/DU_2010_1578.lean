import PlLaw.Ext

/-! DU/2010/1578: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1578
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨1, "DU/1981/101"⟩, ⟨1, "DU/1997/152"⟩, ⟨1, "DU/2009/1240"⟩, ⟨3, "DU/1990/179"⟩, ⟨13, "DU/1991/400"⟩, ⟨35, "DU/1992/254"⟩, ⟨49, "DU/1995/59"⟩, ⟨55, "DU/1997/152"⟩, ⟨60, "DU/1997/776"⟩, ⟨64, "DU/1998/1118"⟩, ⟨65, "DU/1999/1255"⟩, ⟨66, "DU/2000/306"⟩, ⟨71, "DU/2001/747"⟩, ⟨74, "DU/2002/676"⟩, ⟨86, "DU/2004/535"⟩, ⟨99, "DU/2004/2135"⟩, ⟨103, "DU/1991/24"⟩, ⟨108, "DU/2006/708"⟩, ⟨113, "DU/2006/710"⟩, ⟨120, "DU/2006/1199"⟩, ⟨121, "DU/2007/589"⟩, ⟨124, "DU/2009/11"⟩, ⟨130, "DU/2009/157"⟩, ⟨131, "DU/2009/1240"⟩, ⟨134, "DU/2009/1241"⟩, ⟨137, "DU/2010/1482"⟩, ⟨138, "DU/2010/523"⟩, ⟨163, "DU/1997/152"⟩, ⟨165, "DU/2001/627"⟩, ⟨173, "DU/2009/1240"⟩, ⟨178, "DU/2009/1240"⟩, ⟨186, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2004/1001"⟩, ⟨1, "DU/2005/1468"⟩, ⟨52, "DU/1996/410"⟩, ⟨98, "DU/2004/1800"⟩, ⟨164, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1578

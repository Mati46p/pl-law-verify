import PlLaw.Ext

/-! DU/2009/1664: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1664
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1263" => .uchylony
  | "DU/2004/2784" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1458" => .obowiazujacy
  | "DU/2005/1495" => .uchylony
  | "DU/2005/1683" => .obowiazujacy
  | "DU/2005/2008" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2007/607" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1464" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/539" => .uchylony
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1220" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨44, "DU/1992/86"⟩, ⟨45, "DU/1996/622"⟩, ⟨46, "DU/1997/348"⟩, ⟨47, "DU/2009/666"⟩, ⟨47, "DU/2001/639"⟩, ⟨56, "DU/2002/1800"⟩, ⟨60, "DU/2009/1241"⟩, ⟨60, "DU/2004/880"⟩, ⟨61, "DU/2005/1458"⟩, ⟨61, "DU/2005/1683"⟩, ⟨64, "DU/2008/1227"⟩, ⟨68, "DU/2005/202"⟩, ⟨72, "DU/2005/684"⟩, ⟨76, "DU/2008/1464"⟩, ⟨76, "DU/2009/666"⟩, ⟨77, "DU/2009/1070"⟩, ⟨93, "DU/2009/1240"⟩, ⟨94, "DU/2009/1240"⟩, ⟨113, "DU/2009/1241"⟩, ⟨137, "DU/2003/844"⟩, ⟨138, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/150"⟩, ⟨44, "DU/2000/654"⟩, ⟨45, "DU/2005/2008"⟩, ⟨46, "DU/2006/625"⟩, ⟨47, "DU/2007/607"⟩, ⟨55, "DU/2005/2019"⟩, ⟨55, "DU/2001/1229"⟩, ⟨59, "DU/2008/539"⟩, ⟨59, "DU/2003/1966"⟩, ⟨60, "DU/2009/1220"⟩, ⟨61, "DU/2004/1263"⟩, ⟨64, "DU/2004/2784"⟩, ⟨76, "DU/2005/1495"⟩, ⟨138, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1664

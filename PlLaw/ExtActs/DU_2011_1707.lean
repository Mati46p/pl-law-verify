import PlLaw.Ext

/-! DU/2011/1707: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1707
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/379" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/753" => .obowiazujacy
  | "DU/2009/826" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2010/276" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1133" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/1244" => .obowiazujacy
  | "DU/2011/1430" => .obowiazujacy
  | "DU/2011/150" => .uchylony
  | "DU/2011/1599" => .uchylony
  | "DU/2011/1634" => .uchylony
  | "DU/2011/431" => .uchylony
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/626" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/163"⟩, ⟨1, "DU/1997/152"⟩, ⟨5, "DU/2011/1016"⟩, ⟨5, "DU/2011/1243"⟩, ⟨5, "DU/2011/1244"⟩, ⟨5, "DU/1997/776"⟩, ⟨6, "DU/1997/926"⟩, ⟨9, "DU/1999/1255"⟩, ⟨10, "DU/2000/306"⟩, ⟨14, "DU/2006/379"⟩, ⟨14, "DU/2011/622"⟩, ⟨14, "DU/2011/1016"⟩, ⟨18, "DU/2009/11"⟩, ⟨23, "DU/2009/753"⟩, ⟨23, "DU/2009/826"⟩, ⟨24, "DU/2009/1240"⟩, ⟨35, "DU/2010/523"⟩, ⟨35, "DU/2010/1228"⟩, ⟨35, "DU/2010/1578"⟩, ⟨35, "DU/2011/654"⟩, ⟨40, "DU/2010/1726"⟩, ⟨44, "DU/2011/1039"⟩, ⟨45, "DU/2011/1133"⟩, ⟨46, "DU/2011/1175"⟩, ⟨47, "DU/2011/1210"⟩, ⟨54, "DU/2011/1430"⟩, ⟨60, "DU/2001/1070"⟩, ⟨61, "DU/2001/1070"⟩, ⟨66, "DU/2009/1240"⟩, ⟨67, "DU/2009/1240"⟩, ⟨74, "DU/2009/1240"⟩, ⟨84, "DU/2009/1240"⟩, ⟨87, "DU/2009/1240"⟩, ⟨92, "DU/2009/1240"⟩, ⟨95, "DU/2009/1240"⟩, ⟨97, "DU/2004/2135"⟩, ⟨98, "DU/2009/1240"⟩, ⟨101, "DU/2009/1240"⟩, ⟨104, "DU/2000/306"⟩, ⟨115, "DU/1982/19"⟩, ⟨116, "DU/1994/36"⟩, ⟨117, "DU/1994/214"⟩, ⟨118, "DU/2011/1039"⟩, ⟨127, "DU/1997/152"⟩, ⟨128, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/335"⟩, ⟨1, "DU/2011/1634"⟩, ⟨5, "DU/2011/721"⟩, ⟨6, "DU/2005/60"⟩, ⟨9, "DU/2011/431"⟩, ⟨11, "DU/2010/276"⟩, ⟨11, "DU/2000/1216"⟩, ⟨12, "DU/2002/1385"⟩, ⟨13, "DU/2008/415"⟩, ⟨13, "DU/2004/1001"⟩, ⟨18, "DU/2011/626"⟩, ⟨54, "DU/2011/1599"⟩, ⟨54, "DU/1985/138"⟩, ⟨55, "DU/1985/138"⟩, ⟨57, "DU/1997/643"⟩, ⟨58, "DU/1997/643"⟩, ⟨63, "DU/2002/2052"⟩, ⟨64, "DU/2002/2052"⟩, ⟨66, "DU/2011/150"⟩, ⟨97, "DU/2008/1027"⟩, ⟨115, "DU/2006/674"⟩, ⟨116, "DU/2004/66"⟩, ⟨117, "DU/2004/67"⟩, ⟨127, "DU/2011/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1707

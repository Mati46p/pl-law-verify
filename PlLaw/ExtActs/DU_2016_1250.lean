import PlLaw.Ext

/-! DU/2016/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/897" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨5, "DU/1959/62"⟩, ⟨9, "DU/1982/210"⟩, ⟨10, "DU/1989/163"⟩, ⟨13, "DU/1990/179"⟩, ⟨16, "DU/1990/462"⟩, ⟨17, "DU/1991/131"⟩, ⟨24, "DU/1994/414"⟩, ⟨25, "DU/1994/627"⟩, ⟨26, "DU/1995/654"⟩, ⟨27, "DU/1996/32"⟩, ⟨28, "DU/1996/622"⟩, ⟨29, "DU/1997/602"⟩, ⟨30, "DU/1997/741"⟩, ⟨31, "DU/2001/42"⟩, ⟨33, "DU/2001/627"⟩, ⟨34, "DU/2001/747"⟩, ⟨35, "DU/2001/734"⟩, ⟨36, "DU/2001/733"⟩, ⟨38, "DU/2002/253"⟩, ⟨39, "DU/2002/1007"⟩, ⟨40, "DU/2002/1922"⟩, ⟨41, "DU/2003/594"⟩, ⟨42, "DU/2003/717"⟩, ⟨54, "DU/2003/789"⟩, ⟨55, "DU/2003/721"⟩, ⟨57, "DU/2004/881"⟩, ⟨58, "DU/2005/114"⟩, ⟨59, "DU/2006/1354"⟩, ⟨60, "DU/2006/1658"⟩, ⟨63, "DU/2006/1844"⟩, ⟨64, "DU/2007/590"⟩, ⟨65, "DU/2007/1219"⟩, ⟨66, "DU/2008/1227"⟩, ⟨67, "DU/2008/1459"⟩, ⟨68, "DU/2009/340"⟩, ⟨69, "DU/2009/504"⟩, ⟨72, "DU/2009/700"⟩, ⟨73, "DU/2010/489"⟩, ⟨74, "DU/2010/523"⟩, ⟨75, "DU/2010/616"⟩, ⟨76, "DU/2010/675"⟩, ⟨77, "DU/2010/963"⟩, ⟨79, "DU/2011/112"⟩, ⟨81, "DU/2011/789"⟩, ⟨82, "DU/2012/1529"⟩, ⟨83, "DU/2013/1304"⟩, ⟨84, "DU/2014/897"⟩, ⟨85, "DU/2014/1200"⟩, ⟨86, "DU/2015/1265"⟩, ⟨87, "DU/2015/1777"⟩, ⟨96, "DU/1974/141"⟩, ⟨97, "DU/2008/1505"⟩, ⟨100, "DU/1974/141"⟩, ⟨101, "DU/2008/1505"⟩, ⟨105, "DU/2015/1960"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/2001/298"⟩, ⟨37, "DU/2001/1229"⟩, ⟨56, "DU/2004/177"⟩, ⟨78, "DU/2010/1496"⟩, ⟨80, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1250

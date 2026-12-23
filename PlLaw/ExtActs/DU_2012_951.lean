import PlLaw.Ext

/-! DU/2012/951: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_951
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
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
  | "DU/1998/94" => .uchylony
  | "DU/2000/1070" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/1115" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1848" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2005/266" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/858" => .uchylony
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2008/1159" => .uchylony
  | "DU/2008/1194" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1281" => .obowiazujacy
  | "DU/2009/309" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/545" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1243" => .uchylony
  | "DU/2010/133" => .uchylony
  | "DU/2010/1496" => .uchylony
  | "DU/2010/1623" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/651" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/759" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2011/551" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2011/687" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/853" => .obowiazujacy
  | "DU/2012/145" => .uchylony
  | "DU/2012/391" => .uchylony
  | "DU/2012/441" => .obowiazujacy
  | "DU/2012/647" => .uchylony
  | "DU/2012/90" => .uchylony
  | "DU/2012/931" => .uchylony
  | "DU/2012/933" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨6, "DU/2011/853"⟩, ⟨6, "DU/1959/62"⟩, ⟨9, "DU/1982/210"⟩, ⟨10, "DU/1990/179"⟩, ⟨11, "DU/1990/462"⟩, ⟨12, "DU/1991/131"⟩, ⟨15, "DU/1994/414"⟩, ⟨16, "DU/1994/627"⟩, ⟨17, "DU/1995/654"⟩, ⟨18, "DU/1996/32"⟩, ⟨19, "DU/1996/622"⟩, ⟨20, "DU/1997/602"⟩, ⟨21, "DU/1997/741"⟩, ⟨22, "DU/2001/42"⟩, ⟨27, "DU/2001/627"⟩, ⟨29, "DU/2001/747"⟩, ⟨30, "DU/2001/734"⟩, ⟨31, "DU/2001/733"⟩, ⟨33, "DU/2002/253"⟩, ⟨34, "DU/2002/1007"⟩, ⟨35, "DU/2002/1112"⟩, ⟨36, "DU/2002/1922"⟩, ⟨37, "DU/2003/594"⟩, ⟨38, "DU/2003/717"⟩, ⟨47, "DU/2003/789"⟩, ⟨48, "DU/2003/721"⟩, ⟨51, "DU/2004/881"⟩, ⟨52, "DU/2005/114"⟩, ⟨54, "DU/2006/1354"⟩, ⟨55, "DU/2006/1844"⟩, ⟨55, "DU/2009/309"⟩, ⟨55, "DU/2009/545"⟩, ⟨56, "DU/2007/590"⟩, ⟨57, "DU/2010/857"⟩, ⟨57, "DU/2012/441"⟩, ⟨57, "DU/2007/1219"⟩, ⟨58, "DU/2008/1227"⟩, ⟨59, "DU/2008/1459"⟩, ⟨60, "DU/2009/340"⟩, ⟨60, "DU/2009/1281"⟩, ⟨61, "DU/2009/504"⟩, ⟨62, "DU/2009/700"⟩, ⟨62, "DU/2010/358"⟩, ⟨63, "DU/2009/1070"⟩, ⟨64, "DU/2010/489"⟩, ⟨65, "DU/2010/523"⟩, ⟨66, "DU/2010/616"⟩, ⟨69, "DU/2010/675"⟩, ⟨70, "DU/2010/963"⟩, ⟨72, "DU/2011/112"⟩, ⟨74, "DU/2011/789"⟩, ⟨85, "DU/1974/141"⟩, ⟨86, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/437"⟩, ⟨6, "DU/2011/687"⟩, ⟨9, "DU/2003/1848"⟩, ⟨10, "DU/2011/1687"⟩, ⟨11, "DU/2011/675"⟩, ⟨12, "DU/2003/1502"⟩, ⟨15, "DU/2010/1623"⟩, ⟨16, "DU/2012/931"⟩, ⟨17, "DU/2000/1070"⟩, ⟨18, "DU/2003/1115"⟩, ⟨19, "DU/2012/391"⟩, ⟨20, "DU/2005/908"⟩, ⟨21, "DU/2010/651"⟩, ⟨27, "DU/2008/150"⟩, ⟨28, "DU/2010/1243"⟩, ⟨28, "DU/2001/628"⟩, ⟨29, "DU/2006/858"⟩, ⟨31, "DU/2005/266"⟩, ⟨32, "DU/2012/145"⟩, ⟨32, "DU/2001/1229"⟩, ⟨35, "DU/2012/933"⟩, ⟨38, "DU/2012/647"⟩, ⟨47, "DU/2007/94"⟩, ⟨48, "DU/2008/1194"⟩, ⟨49, "DU/2008/1159"⟩, ⟨49, "DU/2003/1188"⟩, ⟨50, "DU/2010/759"⟩, ⟨50, "DU/2004/177"⟩, ⟨53, "DU/2005/1468"⟩, ⟨54, "DU/2012/90"⟩, ⟨57, "DU/2010/133"⟩, ⟨71, "DU/2010/1496"⟩, ⟨71, "DU/2011/551"⟩, ⟨73, "DU/2011/551"⟩, ⟨85, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_951

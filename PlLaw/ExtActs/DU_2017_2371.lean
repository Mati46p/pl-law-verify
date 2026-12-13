import PlLaw.Ext

/-! DU/2017/2371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2012/273" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1716" => .uchylony
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1082" => .uchylony
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1251" => .uchylony
  | "DU/2016/1256" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/2020" => .obowiazujacy
  | "DU/2016/2140" => .obowiazujacy
  | "DU/2016/2176" => .obowiazujacy
  | "DU/2016/2217" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/471" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2017/1065" => .uchylony
  | "DU/2017/108" => .uchylony
  | "DU/2017/1189" => .uchylony
  | "DU/2017/1222" => .uchylony
  | "DU/2017/125" => .uchylony
  | "DU/2017/1292" => .obowiazujacy
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1386" => .obowiazujacy
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/1543" => .obowiazujacy
  | "DU/2017/1557" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/1998" => .uchylony
  | "DU/2017/1999" => .obowiazujacy
  | "DU/2017/2018" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2136" => .uchylony
  | "DU/2017/2162" => .uchylony
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2190" => .uchylony
  | "DU/2017/2191" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2225" => .uchylony
  | "DU/2017/2237" => .uchylony
  | "DU/2017/2290" => .obowiazujacy
  | "DU/2017/285" => .uchylony
  | "DU/2017/286" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/665" => .uchylony
  | "DU/2017/666" => .obowiazujacy
  | "DU/2017/715" => .obowiazujacy
  | "DU/2017/767" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2017/2203"⟩, ⟨1, "DU/1982/19"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/1982/19"⟩, ⟨5, "DU/2017/2201"⟩, ⟨5, "DU/1994/163"⟩, ⟨6, "DU/1994/36"⟩, ⟨8, "DU/2016/2270"⟩, ⟨8, "DU/2017/38"⟩, ⟨8, "DU/2017/715"⟩, ⟨8, "DU/2017/1321"⟩, ⟨8, "DU/2017/1386"⟩, ⟨8, "DU/1994/214"⟩, ⟨11, "DU/2009/1240"⟩, ⟨12, "DU/2009/1240"⟩, ⟨12, "DU/1981/101"⟩, ⟨18, "DU/1997/1080"⟩, ⟨26, "DU/2009/1240"⟩, ⟨31, "DU/2009/1240"⟩, ⟨40, "DU/2009/1240"⟩, ⟨41, "DU/2009/1240"⟩, ⟨45, "DU/2000/306"⟩, ⟨46, "DU/1982/19"⟩, ⟨47, "DU/2016/1579"⟩, ⟨47, "DU/2016/2020"⟩, ⟨47, "DU/2017/1292"⟩, ⟨47, "DU/2017/1321"⟩, ⟨47, "DU/2017/1428"⟩, ⟨47, "DU/2017/1543"⟩, ⟨47, "DU/2011/1039"⟩, ⟨56, "DU/2017/767"⟩, ⟨56, "DU/1997/152"⟩, ⟨57, "DU/2011/1039"⟩, ⟨61, "DU/2017/1557"⟩, ⟨63, "DU/2006/1121"⟩, ⟨65, "DU/2017/1566"⟩, ⟨65, "DU/2017/1999"⟩, ⟨65, "DU/2001/627"⟩, ⟨65, "DU/2009/1070"⟩, ⟨68, "DU/2001/627"⟩, ⟨70, "DU/2009/1540"⟩, ⟨73, "DU/2009/1540"⟩, ⟨74, "DU/2015/1916"⟩, ⟨76, "DU/2016/2176"⟩, ⟨76, "DU/2017/666"⟩, ⟨76, "DU/2017/768"⟩, ⟨76, "DU/2017/1452"⟩, ⟨76, "DU/2017/2217"⟩, ⟨76, "DU/1997/557"⟩, ⟨78, "DU/2016/2176"⟩, ⟨80, "DU/2016/2140"⟩, ⟨80, "DU/2016/2260"⟩, ⟨80, "DU/2017/2018"⟩, ⟨86, "DU/2017/624"⟩, ⟨86, "DU/2017/2290"⟩, ⟨86, "DU/2006/1199"⟩, ⟨87, "DU/2009/1240"⟩, ⟨88, "DU/2009/1240"⟩, ⟨89, "DU/2009/1240"⟩, ⟨91, "DU/2016/1202"⟩, ⟨93, "DU/1994/163"⟩, ⟨94, "DU/2017/767"⟩, ⟨94, "DU/1997/152"⟩, ⟨98, "DU/2000/306"⟩, ⟨99, "DU/2017/1292"⟩, ⟨99, "DU/2017/1321"⟩, ⟨99, "DU/2017/1428"⟩, ⟨99, "DU/2017/1543"⟩, ⟨106, "DU/2011/13"⟩, ⟨112, "DU/2015/1240"⟩, ⟨113, "DU/2015/1916"⟩, ⟨116, "DU/2016/1984"⟩, ⟨119, "DU/2017/1909"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2017/1189"⟩, ⟨5, "DU/2017/2183"⟩, ⟨5, "DU/2017/2191"⟩, ⟨5, "DU/2005/1365"⟩, ⟨6, "DU/2017/2225"⟩, ⟨6, "DU/2012/273"⟩, ⟨8, "DU/2016/708"⟩, ⟨11, "DU/2017/2077"⟩, ⟨11, "DU/2017/108"⟩, ⟨11, "DU/2017/2162"⟩, ⟨12, "DU/2017/1998"⟩, ⟨18, "DU/2016/2217"⟩, ⟨45, "DU/2017/1222"⟩, ⟨47, "DU/2016/1251"⟩, ⟨47, "DU/2017/1065"⟩, ⟨47, "DU/2004/1001"⟩, ⟨56, "DU/2017/125"⟩, ⟨59, "DU/2004/1001"⟩, ⟨61, "DU/2016/1256"⟩, ⟨61, "DU/2004/1001"⟩, ⟨65, "DU/2017/519"⟩, ⟨65, "DU/2017/286"⟩, ⟨70, "DU/2016/471"⟩, ⟨73, "DU/2017/2237"⟩, ⟨76, "DU/2017/665"⟩, ⟨80, "DU/2015/1716"⟩, ⟨80, "DU/2001/804"⟩, ⟨82, "DU/2001/804"⟩, ⟨86, "DU/2017/285"⟩, ⟨91, "DU/2017/2190"⟩, ⟨92, "DU/2005/1365"⟩, ⟨93, "DU/2017/2191"⟩, ⟨94, "DU/2017/125"⟩, ⟨98, "DU/2017/1222"⟩, ⟨99, "DU/2017/1065"⟩, ⟨99, "DU/2004/1001"⟩, ⟨106, "DU/2017/2136"⟩, ⟨113, "DU/2017/2237"⟩, ⟨116, "DU/2016/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2371

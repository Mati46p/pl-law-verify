import PlLaw.Ext

/-! DU/2016/508: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_508
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2005/2000" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1027" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/270" => .uchylony
  | "DU/2013/1038" => .uchylony
  | "DU/2013/1388" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/268" => .uchylony
  | "DU/2013/395" => .uchylony
  | "DU/2013/499" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1114" => .uchylony
  | "DU/2014/1203" => .uchylony
  | "DU/2014/1801" => .uchylony
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1212" => .uchylony
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/1445" => .uchylony
  | "DU/2015/1607" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1855" => .obowiazujacy
  | "DU/2015/1864" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/2164" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/388" => .uchylony
  | "DU/2015/827" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/23" => .uchylony
  | "DU/2016/352" => .uchylony
  | "DU/2016/380" => .uchylony
  | "DU/2016/391" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/446" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2016/177"⟩, ⟨33, "DU/1980/18"⟩, ⟨81, "DU/2016/178"⟩, ⟨81, "DU/2006/1592"⟩, ⟨82, "DU/1998/607"⟩, ⟨82, "DU/2001/1070"⟩, ⟨82, "DU/2011/714"⟩, ⟨107, "DU/2009/1240"⟩, ⟨185, "DU/2015/1607"⟩, ⟨185, "DU/2007/1170"⟩, ⟨196, "DU/1997/553"⟩, ⟨204, "DU/1997/555"⟩, ⟨230, "DU/1964/296"⟩, ⟨231, "DU/2002/1270"⟩, ⟨474, "DU/2005/565"⟩, ⟨495, "DU/1997/602"⟩, ⟨841, "DU/2014/1863"⟩, ⟨841, "DU/2015/1274"⟩, ⟨841, "DU/2015/2281"⟩, ⟨841, "DU/2016/178"⟩, ⟨841, "DU/2015/1337"⟩, ⟨841, "DU/2015/1864"⟩, ⟨841, "DU/2010/1131"⟩, ⟨841, "DU/2010/1427"⟩, ⟨912, "DU/2016/178"⟩, ⟨912, "DU/1997/738"⟩, ⟨971, "DU/1997/557"⟩, ⟨1225, "DU/2013/1650"⟩, ⟨1426, "DU/2001/1148"⟩, ⟨1432, "DU/2015/1844"⟩, ⟨1432, "DU/2015/1855"⟩, ⟨1432, "DU/2016/437"⟩, ⟨1432, "DU/2002/1661"⟩, ⟨1446, "DU/2004/1843"⟩, ⟨1446, "DU/2009/498"⟩, ⟨1446, "DU/2016/178"⟩, ⟨1462, "DU/1964/93"⟩, ⟨1514, "DU/2002/1270"⟩, ⟨1526, "DU/2002/1270"⟩, ⟨1528, "DU/1960/168"⟩, ⟨1534, "DU/2002/1270"⟩, ⟨1539, "DU/1960/168"⟩, ⟨1558, "DU/1990/95"⟩, ⟨1558, "DU/1998/578"⟩, ⟨1559, "DU/1998/578"⟩, ⟨1599, "DU/2012/1529"⟩, ⟨1599, "DU/2015/1830"⟩, ⟨1599, "DU/2016/178"⟩, ⟨1614, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/2005/2000"⟩, ⟨81, "DU/2013/1388"⟩, ⟨107, "DU/2013/885"⟩, ⟨129, "DU/2015/2164"⟩, ⟨129, "DU/2004/177"⟩, ⟨168, "DU/2015/827"⟩, ⟨168, "DU/1967/220"⟩, ⟨185, "DU/2014/1203"⟩, ⟨230, "DU/2014/101"⟩, ⟨231, "DU/2012/270"⟩, ⟨350, "DU/1967/220"⟩, ⟨474, "DU/2014/1114"⟩, ⟨474, "DU/2016/352"⟩, ⟨495, "DU/2012/1137"⟩, ⟨841, "DU/2013/268"⟩, ⟨841, "DU/2013/1038"⟩, ⟨841, "DU/2016/391"⟩, ⟨841, "DU/2015/388"⟩, ⟨841, "DU/2016/352"⟩, ⟨841, "DU/2006/1027"⟩, ⟨912, "DU/2014/1801"⟩, ⟨1426, "DU/2013/395"⟩, ⟨1432, "DU/2015/1212"⟩, ⟨1462, "DU/2016/380"⟩, ⟨1507, "DU/2013/499"⟩, ⟨1507, "DU/2002/2052"⟩, ⟨1528, "DU/2016/23"⟩, ⟨1558, "DU/2016/446"⟩, ⟨1558, "DU/2015/1445"⟩, ⟨1558, "DU/2015/1890"⟩, ⟨1599, "DU/2009/1474"⟩, ⟨1603, "DU/2009/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_508

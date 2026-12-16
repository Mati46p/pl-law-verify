import PlLaw.Ext

/-! DU/1992/85: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_85
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/12" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/2037" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/1926" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1448" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2056" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2016/1948"⟩, ⟨2, "DU/2016/1926"⟩, ⟨3, "DU/2017/60"⟩, ⟨5, "DU/2017/624"⟩, ⟨6, "DU/2017/648"⟩, ⟨7, "DU/2017/1089"⟩, ⟨8, "DU/2017/1448"⟩, ⟨9, "DU/2017/1566"⟩, ⟨10, "DU/2017/2056"⟩, ⟨10, "DU/1992/86"⟩, ⟨65, "DU/2006/1353"⟩, ⟨66, "DU/2016/1206"⟩, ⟨90, "DU/1994/591"⟩, ⟨92, "DU/1964/93"⟩, ⟨101, "DU/2015/978"⟩, ⟨103, "DU/2004/535"⟩, ⟨104, "DU/2009/100"⟩, ⟨128, "DU/2005/1538"⟩, ⟨139, "DU/2005/1538"⟩, ⟨141, "DU/2001/508"⟩, ⟨148, "DU/2010/619"⟩, ⟨149, "DU/2010/619"⟩, ⟨150, "DU/2010/618"⟩, ⟨151, "DU/2010/618"⟩, ⟨165, "DU/2004/1546"⟩, ⟨179, "DU/2009/1240"⟩, ⟨182, "DU/2017/1566"⟩, ⟨203, "DU/1998/887"⟩, ⟨204, "DU/1998/887"⟩, ⟨208, "DU/2004/2135"⟩, ⟨210, "DU/2016/996"⟩, ⟨225, "DU/1997/939"⟩, ⟨227, "DU/1997/939"⟩, ⟨246, "DU/2006/1353"⟩, ⟨322, "DU/2000/983"⟩, ⟨325, "DU/2003/2221"⟩, ⟨399, "DU/2000/983"⟩, ⟨400, "DU/2003/2221"⟩, ⟨401, "DU/2016/996"⟩, ⟨408, "DU/2016/1947"⟩, ⟨411, "DU/2009/1240"⟩, ⟨429, "DU/2008/730"⟩, ⟨431, "DU/2008/730"⟩, ⟨434, "DU/1997/939"⟩, ⟨445, "DU/2013/888"⟩, ⟨469, "DU/2006/1353"⟩, ⟨492, "DU/2016/996"⟩, ⟨514, "DU/2016/996"⟩, ⟨515, "DU/2016/996"⟩, ⟨553, "DU/2013/888"⟩, ⟨564, "DU/1997/934"⟩, ⟨633, "DU/1991/350"⟩, ⟨637, "DU/1991/350"⟩, ⟨638, "DU/1991/350"⟩, ⟨640, "DU/1991/350"⟩, ⟨658, "DU/1991/350"⟩, ⟨659, "DU/1998/887"⟩, ⟨665, "DU/2006/1353"⟩, ⟨699, "DU/1997/939"⟩, ⟨700, "DU/1997/939"⟩, ⟨724, "DU/2006/1353"⟩, ⟨766, "DU/2003/873"⟩, ⟨774, "DU/2001/639"⟩, ⟨775, "DU/2005/202"⟩, ⟨776, "DU/2015/1688"⟩, ⟨777, "DU/2009/666"⟩, ⟨778, "DU/2013/888"⟩, ⟨809, "DU/1997/776"⟩, ⟨847, "DU/1991/350"⟩, ⟨848, "DU/1998/887"⟩, ⟨849, "DU/1991/350"⟩, ⟨850, "DU/2003/873"⟩, ⟨851, "DU/2015/1844"⟩, ⟨868, "DU/1997/553"⟩, ⟨872, "DU/2015/1844"⟩, ⟨873, "DU/2016/68"⟩, ⟨874, "DU/2016/996"⟩, ⟨887, "DU/2015/978"⟩, ⟨898, "DU/2015/978"⟩, ⟨989, "DU/2001/508"⟩, ⟨1068, "DU/2016/1206"⟩, ⟨1069, "DU/1998/930"⟩, ⟨1145, "DU/2006/1353"⟩, ⟨1203, "DU/2010/857"⟩, ⟨1229, "DU/1997/44"⟩, ⟨1237, "DU/1994/600"⟩, ⟨1247, "DU/2006/651"⟩, ⟨1252, "DU/2000/983"⟩, ⟨1262, "DU/2009/1240"⟩, ⟨1263, "DU/2014/1146"⟩, ⟨1265, "DU/2001/906"⟩, ⟨1266, "DU/2001/906"⟩, ⟨1268, "DU/2000/1252"⟩, ⟨1269, "DU/2016/996"⟩, ⟨1292, "DU/2005/1538"⟩, ⟨1312, "DU/1964/93"⟩, ⟨1383, "DU/2003/873"⟩, ⟨1396, "DU/1991/350"⟩, ⟨1399, "DU/1991/350"⟩, ⟨1403, "DU/1991/350"⟩, ⟨1406, "DU/2003/873"⟩, ⟨1425, "DU/1991/350"⟩, ⟨1588, "DU/2005/1538"⟩, ⟨1680, "DU/2004/2135"⟩, ⟨1746, "DU/1991/350"⟩, ⟨1766, "DU/1997/938"⟩, ⟨1768, "DU/1994/591"⟩, ⟨1773, "DU/1994/591"⟩, ⟨1779, "DU/1989/443"⟩, ⟨1795, "DU/2014/40"⟩, ⟨1810, "DU/2016/1926"⟩, ⟨1812, "DU/2017/1566"⟩, ⟨1813, "DU/2017/624"⟩, ⟨1821, "DU/2016/1948"⟩, ⟨1822, "DU/2017/1089"⟩, ⟨1826, "DU/2006/1039"⟩, ⟨1827, "DU/2017/2056"⟩, ⟨1828, "DU/2016/1933"⟩, ⟨1834, "DU/2017/1448"⟩, ⟨1840, "DU/2017/60"⟩, ⟨1855, "DU/2017/648"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨146, "DU/2005/1365"⟩, ⟨147, "DU/2005/1365"⟩, ⟨614, "DU/2004/1800"⟩, ⟨717, "DU/2004/1807"⟩, ⟨718, "DU/2004/1807"⟩, ⟨1245, "DU/2005/491"⟩, ⟨1333, "DU/1991/253"⟩, ⟨1427, "DU/2010/615"⟩, ⟨1435, "DU/2010/615"⟩, ⟨1778, "DU/1989/12"⟩, ⟨1806, "DU/2003/2037"⟩, ⟨1844, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_85

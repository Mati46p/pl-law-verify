import PlLaw.Ext

/-! DU/1985/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/90" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/414"⟩, ⟨17, "DU/1994/414"⟩, ⟨39, "DU/1994/414"⟩, ⟨40, "DU/1994/414"⟩, ⟨53, "DU/2003/717"⟩, ⟨53, "DU/1997/602"⟩, ⟨53, "DU/2004/880"⟩, ⟨55, "DU/1997/602"⟩, ⟨57, "DU/1991/351"⟩, ⟨57, "DU/2006/1410"⟩, ⟨62, "DU/1997/602"⟩, ⟨83, "DU/2016/542"⟩, ⟨86, "DU/2011/1175"⟩, ⟨91, "DU/1997/602"⟩, ⟨161, "DU/1997/602"⟩, ⟨163, "DU/1997/602"⟩, ⟨164, "DU/1997/602"⟩, ⟨171, "DU/2018/317"⟩, ⟨173, "DU/1997/602"⟩, ⟨174, "DU/1997/602"⟩, ⟨177, "DU/2018/317"⟩, ⟨184, "DU/1997/602"⟩, ⟨194, "DU/2018/317"⟩, ⟨208, "DU/2009/100"⟩, ⟨209, "DU/2007/136"⟩, ⟨210, "DU/2016/1920"⟩, ⟨222, "DU/2002/1679"⟩, ⟨230, "DU/2018/317"⟩, ⟨237, "DU/1983/173"⟩, ⟨275, "DU/2007/136"⟩, ⟨309, "DU/2002/1679"⟩, ⟨335, "DU/1994/627"⟩, ⟨337, "DU/1994/627"⟩, ⟨363, "DU/2019/2019"⟩, ⟨366, "DU/2016/1947"⟩, ⟨377, "DU/1994/627"⟩, ⟨388, "DU/2016/1947"⟩, ⟨393, "DU/1994/627"⟩, ⟨418, "DU/1997/602"⟩, ⟨419, "DU/1997/602"⟩, ⟨451, "DU/1997/602"⟩, ⟨453, "DU/1997/602"⟩, ⟨512, "DU/1997/484"⟩, ⟨515, "DU/1997/926"⟩, ⟨531, "DU/2017/708"⟩, ⟨537, "DU/2010/618"⟩, ⟨539, "DU/2010/618"⟩, ⟨614, "DU/1997/602"⟩, ⟨615, "DU/1997/602"⟩, ⟨617, "DU/1966/151"⟩, ⟨625, "DU/1997/602"⟩, ⟨627, "DU/1997/602"⟩, ⟨628, "DU/1997/602"⟩, ⟨648, "DU/1997/602"⟩, ⟨678, "DU/1966/151"⟩, ⟨680, "DU/1983/173"⟩, ⟨687, "DU/2024/1221"⟩, ⟨687, "DU/2019/125"⟩, ⟨703, "DU/2012/1529"⟩, ⟨704, "DU/1960/168"⟩, ⟨721, "DU/1997/602"⟩, ⟨722, "DU/1997/602"⟩, ⟨726, "DU/1966/151"⟩, ⟨736, "DU/2001/1148"⟩, ⟨744, "DU/1971/114"⟩, ⟨744, "DU/1997/602"⟩, ⟨749, "DU/1997/741"⟩, ⟨754, "DU/1994/627"⟩, ⟨755, "DU/1994/627"⟩, ⟨782, "DU/2024/1221"⟩, ⟨818, "DU/2018/646"⟩, ⟨880, "DU/2024/1221"⟩, ⟨880, "DU/2019/125"⟩, ⟨886, "DU/2018/646"⟩, ⟨891, "DU/1966/151"⟩, ⟨900, "DU/1997/484"⟩, ⟨917, "DU/2024/1221"⟩, ⟨917, "DU/2019/125"⟩, ⟨931, "DU/2014/827"⟩, ⟨1004, "DU/1994/627"⟩, ⟨1047, "DU/2016/542"⟩, ⟨1048, "DU/2016/542"⟩, ⟨1049, "DU/2016/542"⟩, ⟨1050, "DU/2016/542"⟩, ⟨1051, "DU/2016/542"⟩, ⟨1052, "DU/2016/542"⟩, ⟨1053, "DU/2016/542"⟩, ⟨1060, "DU/2024/1221"⟩, ⟨1061, "DU/2016/542"⟩, ⟨1068, "DU/2016/542"⟩, ⟨1078, "DU/1994/627"⟩, ⟨1113, "DU/2016/542"⟩, ⟨1114, "DU/2016/542"⟩, ⟨1116, "DU/2016/542"⟩, ⟨1118, "DU/2016/542"⟩, ⟨1121, "DU/2016/542"⟩, ⟨1142, "DU/1994/591"⟩, ⟨1173, "DU/1964/296"⟩, ⟨1190, "DU/1964/296"⟩, ⟨1213, "DU/1994/414"⟩, ⟨1242, "DU/2007/136"⟩, ⟨1277, "DU/1964/93"⟩, ⟨1306, "DU/2007/136"⟩, ⟨1307, "DU/2022/655"⟩, ⟨1338, "DU/2003/721"⟩, ⟨1340, "DU/1990/461"⟩, ⟨1342, "DU/1997/602"⟩, ⟨1371, "DU/1990/462"⟩, ⟨1371, "DU/1990/461"⟩, ⟨1372, "DU/2016/1947"⟩, ⟨1373, "DU/2001/1371"⟩, ⟨1425, "DU/1997/741"⟩, ⟨1479, "DU/1994/414"⟩, ⟨1515, "DU/2008/1227"⟩, ⟨1634, "DU/2018/1668"⟩, ⟨1634, "DU/2010/618"⟩, ⟨1675, "DU/1994/414"⟩, ⟨1678, "DU/1994/414"⟩, ⟨1679, "DU/1994/414"⟩, ⟨1683, "DU/1960/168"⟩, ⟨1686, "DU/2011/981"⟩, ⟨1734, "DU/2024/1221"⟩, ⟨1740, "DU/2010/675"⟩, ⟨1749, "DU/2009/1240"⟩, ⟨1750, "DU/2024/1221"⟩, ⟨1758, "DU/2010/675"⟩, ⟨1770, "DU/1994/414"⟩, ⟨1775, "DU/2009/1240"⟩, ⟨1787, "DU/2007/136"⟩, ⟨1796, "DU/1960/168"⟩, ⟨1811, "DU/2019/2019"⟩, ⟨1813, "DU/1960/168"⟩, ⟨1817, "DU/2011/981"⟩, ⟨1827, "DU/2010/675"⟩, ⟨1834, "DU/2004/880"⟩, ⟨1835, "DU/1991/31"⟩, ⟨1837, "DU/1960/168"⟩, ⟨1847, "DU/1990/95"⟩, ⟨1847, "DU/1998/578"⟩, ⟨1847, "DU/1998/576"⟩, ⟨1856, "DU/1960/168"⟩, ⟨1860, "DU/1960/168"⟩, ⟨1868, "DU/2007/136"⟩, ⟨1880, "DU/1994/627"⟩, ⟨1885, "DU/1966/151"⟩, ⟨1888, "DU/2011/981"⟩, ⟨1889, "DU/1960/168"⟩, ⟨1903, "DU/2004/880"⟩, ⟨1905, "DU/2011/235"⟩, ⟨1906, "DU/2017/59"⟩, ⟨1907, "DU/2017/59"⟩, ⟨1908, "DU/2011/887"⟩, ⟨1909, "DU/2003/1568"⟩, ⟨1911, "DU/2005/1399"⟩, ⟨1912, "DU/2011/981"⟩, ⟨1913, "DU/2001/627"⟩, ⟨1916, "DU/2011/654"⟩, ⟨1917, "DU/1999/412"⟩, ⟨1932, "DU/2017/1566"⟩, ⟨1943, "DU/1990/461"⟩, ⟨1960, "DU/1997/602"⟩, ⟨1970, "DU/1997/602"⟩, ⟨1973, "DU/1997/602"⟩, ⟨1979, "DU/1997/602"⟩, ⟨1988, "DU/1971/114"⟩, ⟨1997, "DU/1994/414"⟩, ⟨2009, "DU/1994/414"⟩, ⟨2032, "DU/2011/13"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2042, "DU/1962/90"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_60

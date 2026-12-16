import PlLaw.Ext

/-! DU/1994/414: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_414
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/229" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1080" => .obowiazujacy
  | "DU/2025/1535" => .obowiazujacy
  | "DU/2025/1673" => .obowiazujacy
  | "DU/2025/1847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/1989/163"⟩, ⟨31, "DU/1989/163"⟩, ⟨36, "DU/2001/42"⟩, ⟨40, "DU/2003/717"⟩, ⟨40, "DU/1997/348"⟩, ⟨87, "DU/1960/168"⟩, ⟨88, "DU/1997/741"⟩, ⟨88, "DU/1960/168"⟩, ⟨94, "DU/2024/1907"⟩, ⟨101, "DU/2019/1696"⟩, ⟨104, "DU/2019/1696"⟩, ⟨111, "DU/1991/351"⟩, ⟨116, "DU/2005/565"⟩, ⟨120, "DU/1991/351"⟩, ⟨124, "DU/2019/1696"⟩, ⟨129, "DU/1960/168"⟩, ⟨149, "DU/2018/1668"⟩, ⟨157, "DU/2012/1529"⟩, ⟨157, "DU/2020/2320"⟩, ⟨164, "DU/1998/1118"⟩, ⟨200, "DU/1960/168"⟩, ⟨266, "DU/2018/1668"⟩, ⟨346, "DU/2004/881"⟩, ⟨418, "DU/1989/163"⟩, ⟨425, "DU/1960/168"⟩, ⟨426, "DU/2008/1227"⟩, ⟨427, "DU/2008/1227"⟩, ⟨448, "DU/2011/981"⟩, ⟨478, "DU/1985/60"⟩, ⟨478, "DU/2018/317"⟩, ⟨491, "DU/1997/44"⟩, ⟨492, "DU/2003/789"⟩, ⟨499, "DU/2014/40"⟩, ⟨522, "DU/2018/317"⟩, ⟨526, "DU/1985/60"⟩, ⟨542, "DU/2015/478"⟩, ⟨549, "DU/2015/478"⟩, ⟨550, "DU/2015/478"⟩, ⟨564, "DU/2010/675"⟩, ⟨564, "DU/1985/60"⟩, ⟨567, "DU/2008/1227"⟩, ⟨573, "DU/2024/1221"⟩, ⟨585, "DU/2008/1227"⟩, ⟨589, "DU/1997/553"⟩, ⟨596, "DU/1985/60"⟩, ⟨597, "DU/1985/60"⟩, ⟨598, "DU/1985/60"⟩, ⟨599, "DU/1985/60"⟩, ⟨600, "DU/1985/60"⟩, ⟨607, "DU/2005/565"⟩, ⟨627, "DU/2012/1529"⟩, ⟨651, "DU/2005/565"⟩, ⟨667, "DU/2005/565"⟩, ⟨681, "DU/2008/1227"⟩, ⟨695, "DU/1991/131"⟩, ⟨696, "DU/1997/348"⟩, ⟨715, "DU/1991/131"⟩, ⟨721, "DU/1985/60"⟩, ⟨722, "DU/1985/60"⟩, ⟨723, "DU/1985/60"⟩, ⟨724, "DU/1985/60"⟩, ⟨725, "DU/1985/60"⟩, ⟨729, "DU/1997/348"⟩, ⟨730, "DU/2008/1227"⟩, ⟨731, "DU/1997/348"⟩, ⟨731, "DU/2024/1907"⟩, ⟨737, "DU/2005/565"⟩, ⟨742, "DU/1960/168"⟩, ⟨744, "DU/1991/131"⟩, ⟨745, "DU/2019/1696"⟩, ⟨802, "DU/2005/565"⟩, ⟨807, "DU/2008/1227"⟩, ⟨808, "DU/2008/1227"⟩, ⟨815, "DU/2008/1227"⟩, ⟨834, "DU/2008/1227"⟩, ⟨842, "DU/2023/1597"⟩, ⟨845, "DU/1997/348"⟩, ⟨848, "DU/1997/348"⟩, ⟨850, "DU/2003/717"⟩, ⟨853, "DU/2008/1227"⟩, ⟨858, "DU/1964/296"⟩, ⟨876, "DU/2005/565"⟩, ⟨918, "DU/2005/565"⟩, ⟨923, "DU/1960/168"⟩, ⟨925, "DU/2008/1227"⟩, ⟨925, "DU/1991/131"⟩, ⟨928, "DU/2008/1227"⟩, ⟨934, "DU/1999/412"⟩, ⟨951, "DU/2005/565"⟩, ⟨954, "DU/2003/789"⟩, ⟨976, "DU/2005/565"⟩, ⟨1037, "DU/2005/565"⟩, ⟨1063, "DU/2004/881"⟩, ⟨1071, "DU/2005/565"⟩, ⟨1073, "DU/1964/93"⟩, ⟨1152, "DU/2005/565"⟩, ⟨1155, "DU/1983/173"⟩, ⟨1190, "DU/1983/173"⟩, ⟨1233, "DU/2008/1227"⟩, ⟨1246, "DU/2008/1227"⟩, ⟨1247, "DU/2008/1227"⟩, ⟨1248, "DU/2008/1227"⟩, ⟨1258, "DU/1997/926"⟩, ⟨1259, "DU/1997/926"⟩, ⟨1329, "DU/2008/1227"⟩, ⟨1336, "DU/2008/1227"⟩, ⟨1337, "DU/2008/1227"⟩, ⟨1360, "DU/2005/565"⟩, ⟨1402, "DU/2000/1321"⟩, ⟨1403, "DU/2000/1321"⟩, ⟨1404, "DU/1989/163"⟩, ⟨1408, "DU/2003/717"⟩, ⟨1409, "DU/1985/60"⟩, ⟨1410, "DU/1985/60"⟩, ⟨1411, "DU/1985/60"⟩, ⟨1412, "DU/1985/60"⟩, ⟨1413, "DU/1985/60"⟩, ⟨1426, "DU/2005/565"⟩, ⟨1440, "DU/1991/131"⟩, ⟨1485, "DU/1997/926"⟩, ⟨1487, "DU/1960/168"⟩, ⟨1498, "DU/1997/926"⟩, ⟨1510, "DU/1991/351"⟩, ⟨1544, "DU/2005/565"⟩, ⟨1550, "DU/1983/173"⟩, ⟨1624, "DU/1983/173"⟩, ⟨1678, "DU/2008/1459"⟩, ⟨1679, "DU/2002/676"⟩, ⟨1680, "DU/2025/1080"⟩, ⟨1680, "DU/2005/565"⟩, ⟨1697, "DU/2014/1200"⟩, ⟨1711, "DU/2016/961"⟩, ⟨1734, "DU/2008/1227"⟩, ⟨1741, "DU/2008/1227"⟩, ⟨1746, "DU/2005/565"⟩, ⟨1849, "DU/2016/1579"⟩, ⟨1888, "DU/2017/1529"⟩, ⟨1927, "DU/2016/961"⟩, ⟨1931, "DU/1998/578"⟩, ⟨1953, "DU/1960/168"⟩, ⟨1963, "DU/1960/168"⟩, ⟨2008, "DU/2016/961"⟩, ⟨2033, "DU/1997/348"⟩, ⟨2036, "DU/1960/168"⟩, ⟨2038, "DU/1983/173"⟩, ⟨2054, "DU/2018/646"⟩, ⟨2104, "DU/1964/93"⟩, ⟨2116, "DU/1960/168"⟩, ⟨2118, "DU/2005/565"⟩, ⟨2180, "DU/2002/558"⟩, ⟨2286, "DU/1994/414"⟩, ⟨2289, "DU/2025/1847"⟩, ⟨2289, "DU/2025/1535"⟩, ⟨2314, "DU/2025/1080"⟩, ⟨2330, "DU/2025/1673"⟩, ⟨2344, "DU/2023/1688"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2284, "DU/1974/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_414

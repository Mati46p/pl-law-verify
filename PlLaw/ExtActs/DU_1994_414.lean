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
  | "DU/2001/747" => .obowiazujacy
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
  | "DU/2015/1265" => .obowiazujacy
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
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1080" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1989/163"⟩, ⟨39, "DU/1989/163"⟩, ⟨44, "DU/2001/42"⟩, ⟨51, "DU/2003/717"⟩, ⟨52, "DU/1997/348"⟩, ⟨99, "DU/1960/168"⟩, ⟨100, "DU/1997/741"⟩, ⟨100, "DU/1960/168"⟩, ⟨107, "DU/2024/1907"⟩, ⟨114, "DU/2019/1696"⟩, ⟨117, "DU/2019/1696"⟩, ⟨126, "DU/1991/351"⟩, ⟨131, "DU/2005/565"⟩, ⟨135, "DU/1991/351"⟩, ⟨140, "DU/2019/1696"⟩, ⟨145, "DU/1960/168"⟩, ⟨166, "DU/2018/1668"⟩, ⟨174, "DU/2012/1529"⟩, ⟨174, "DU/2020/2320"⟩, ⟨181, "DU/1998/1118"⟩, ⟨218, "DU/1960/168"⟩, ⟨283, "DU/2018/1668"⟩, ⟨361, "DU/2004/881"⟩, ⟨432, "DU/1989/163"⟩, ⟨439, "DU/1960/168"⟩, ⟨440, "DU/2008/1227"⟩, ⟨441, "DU/2008/1227"⟩, ⟨467, "DU/2011/981"⟩, ⟨495, "DU/1985/60"⟩, ⟨496, "DU/2018/317"⟩, ⟨510, "DU/1997/44"⟩, ⟨516, "DU/2003/789"⟩, ⟨525, "DU/2014/40"⟩, ⟨553, "DU/2018/317"⟩, ⟨557, "DU/1985/60"⟩, ⟨584, "DU/2015/478"⟩, ⟨593, "DU/2015/478"⟩, ⟨595, "DU/2015/478"⟩, ⟨614, "DU/2010/675"⟩, ⟨615, "DU/2015/478"⟩, ⟨616, "DU/1985/60"⟩, ⟨620, "DU/2008/1227"⟩, ⟨624, "DU/2024/1221"⟩, ⟨638, "DU/2008/1227"⟩, ⟨646, "DU/1997/553"⟩, ⟨653, "DU/1985/60"⟩, ⟨654, "DU/1985/60"⟩, ⟨655, "DU/1985/60"⟩, ⟨656, "DU/1985/60"⟩, ⟨657, "DU/1985/60"⟩, ⟨665, "DU/2005/565"⟩, ⟨685, "DU/2012/1529"⟩, ⟨708, "DU/2005/565"⟩, ⟨724, "DU/2005/565"⟩, ⟨738, "DU/2008/1227"⟩, ⟨752, "DU/1991/131"⟩, ⟨754, "DU/1997/348"⟩, ⟨772, "DU/1991/131"⟩, ⟨778, "DU/1985/60"⟩, ⟨779, "DU/1985/60"⟩, ⟨780, "DU/1985/60"⟩, ⟨781, "DU/1985/60"⟩, ⟨782, "DU/1985/60"⟩, ⟨786, "DU/1997/348"⟩, ⟨787, "DU/2008/1227"⟩, ⟨788, "DU/1997/348"⟩, ⟨789, "DU/2024/1907"⟩, ⟨795, "DU/2005/565"⟩, ⟨800, "DU/1960/168"⟩, ⟨802, "DU/1991/131"⟩, ⟨803, "DU/2019/1696"⟩, ⟨860, "DU/2005/565"⟩, ⟨865, "DU/2008/1227"⟩, ⟨866, "DU/2008/1227"⟩, ⟨873, "DU/2008/1227"⟩, ⟨893, "DU/2008/1227"⟩, ⟨901, "DU/2023/1597"⟩, ⟨904, "DU/1997/348"⟩, ⟨907, "DU/1997/348"⟩, ⟨909, "DU/2003/717"⟩, ⟨912, "DU/2008/1227"⟩, ⟨917, "DU/1964/296"⟩, ⟨935, "DU/2005/565"⟩, ⟨977, "DU/2005/565"⟩, ⟨982, "DU/1960/168"⟩, ⟨984, "DU/2008/1227"⟩, ⟨984, "DU/1991/131"⟩, ⟨987, "DU/2008/1227"⟩, ⟨993, "DU/1999/412"⟩, ⟨1009, "DU/2005/565"⟩, ⟨1011, "DU/2003/789"⟩, ⟨1032, "DU/2005/565"⟩, ⟨1098, "DU/2005/565"⟩, ⟨1124, "DU/2004/881"⟩, ⟨1132, "DU/2005/565"⟩, ⟨1134, "DU/1964/93"⟩, ⟨1213, "DU/2005/565"⟩, ⟨1216, "DU/1983/173"⟩, ⟨1249, "DU/1983/173"⟩, ⟨1293, "DU/2008/1227"⟩, ⟨1307, "DU/2008/1227"⟩, ⟨1308, "DU/2008/1227"⟩, ⟨1309, "DU/2008/1227"⟩, ⟨1318, "DU/1997/926"⟩, ⟨1319, "DU/1997/926"⟩, ⟨1393, "DU/2008/1227"⟩, ⟨1401, "DU/2008/1227"⟩, ⟨1402, "DU/2008/1227"⟩, ⟨1424, "DU/2005/565"⟩, ⟨1464, "DU/2000/1321"⟩, ⟨1465, "DU/2000/1321"⟩, ⟨1466, "DU/1989/163"⟩, ⟨1468, "DU/2014/1200"⟩, ⟨1470, "DU/2003/717"⟩, ⟨1471, "DU/1985/60"⟩, ⟨1472, "DU/1985/60"⟩, ⟨1473, "DU/1985/60"⟩, ⟨1474, "DU/1985/60"⟩, ⟨1475, "DU/1985/60"⟩, ⟨1489, "DU/2005/565"⟩, ⟨1504, "DU/1991/131"⟩, ⟨1550, "DU/1997/926"⟩, ⟨1552, "DU/1960/168"⟩, ⟨1563, "DU/1997/926"⟩, ⟨1575, "DU/1991/351"⟩, ⟨1611, "DU/2005/565"⟩, ⟨1617, "DU/1983/173"⟩, ⟨1691, "DU/1983/173"⟩, ⟨1745, "DU/2008/1459"⟩, ⟨1747, "DU/2002/676"⟩, ⟨1748, "DU/2025/1080"⟩, ⟨1749, "DU/2005/565"⟩, ⟨1766, "DU/2014/1200"⟩, ⟨1766, "DU/2001/747"⟩, ⟨1779, "DU/2016/961"⟩, ⟨1802, "DU/2008/1227"⟩, ⟨1809, "DU/2008/1227"⟩, ⟨1814, "DU/2005/565"⟩, ⟨1918, "DU/2016/1579"⟩, ⟨1957, "DU/2017/1529"⟩, ⟨1996, "DU/2015/1265"⟩, ⟨1997, "DU/2016/961"⟩, ⟨2001, "DU/1998/578"⟩, ⟨2023, "DU/1960/168"⟩, ⟨2033, "DU/1960/168"⟩, ⟨2078, "DU/2016/961"⟩, ⟨2103, "DU/1997/348"⟩, ⟨2106, "DU/1960/168"⟩, ⟨2108, "DU/1983/173"⟩, ⟨2124, "DU/2018/646"⟩, ⟨2174, "DU/1964/93"⟩, ⟨2186, "DU/1960/168"⟩, ⟨2188, "DU/2005/565"⟩, ⟨2248, "DU/2002/558"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2363, "DU/1974/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_414

import PlLaw.Ext

/-! DU/2018/1668: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1668
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2010/619"⟩, ⟨31, "DU/2010/618"⟩, ⟨33, "DU/2019/534"⟩, ⟨38, "DU/2017/1530"⟩, ⟨39, "DU/2010/616"⟩, ⟨40, "DU/2010/617"⟩, ⟨41, "DU/2019/447"⟩, ⟨42, "DU/2022/1459"⟩, ⟨145, "DU/1991/234"⟩, ⟨152, "DU/2006/1592"⟩, ⟨155, "DU/2016/2259"⟩, ⟨157, "DU/2006/1592"⟩, ⟨252, "DU/2016/64"⟩, ⟨372, "DU/1983/173"⟩, ⟨461, "DU/1966/151"⟩, ⟨467, "DU/1966/151"⟩, ⟨474, "DU/1983/173"⟩, ⟨475, "DU/1983/173"⟩, ⟨479, "DU/1960/168"⟩, ⟨510, "DU/1974/141"⟩, ⟨553, "DU/2011/1039"⟩, ⟨560, "DU/2009/1240"⟩, ⟨571, "DU/2011/1039"⟩, ⟨621, "DU/2016/64"⟩, ⟨664, "DU/1991/425"⟩, ⟨672, "DU/1991/425"⟩, ⟨721, "DU/2023/1234"⟩, ⟨802, "DU/1998/1118"⟩, ⟨858, "DU/2003/2255"⟩, ⟨858, "DU/2002/1679"⟩, ⟨861, "DU/2003/2255"⟩, ⟨872, "DU/1991/350"⟩, ⟨878, "DU/2003/2255"⟩, ⟨878, "DU/2002/1679"⟩, ⟨880, "DU/2004/593"⟩, ⟨882, "DU/1997/776"⟩, ⟨931, "DU/1997/484"⟩, ⟨932, "DU/2011/715"⟩, ⟨1011, "DU/1997/484"⟩, ⟨1016, "DU/2011/715"⟩, ⟨1053, "DU/1997/152"⟩, ⟨1176, "DU/1994/83"⟩, ⟨1186, "DU/1974/141"⟩, ⟨1216, "DU/1974/141"⟩, ⟨1232, "DU/1982/214"⟩, ⟨1234, "DU/2017/59"⟩, ⟨1265, "DU/1974/141"⟩, ⟨1297, "DU/1974/141"⟩, ⟨1366, "DU/1998/1118"⟩, ⟨1369, "DU/2011/235"⟩, ⟨1381, "DU/1974/141"⟩, ⟨1402, "DU/2016/2259"⟩, ⟨1427, "DU/1998/1118"⟩, ⟨1451, "DU/1994/83"⟩, ⟨1451, "DU/2003/1300"⟩, ⟨1463, "DU/2016/64"⟩, ⟨1468, "DU/2016/64"⟩, ⟨1471, "DU/2017/59"⟩, ⟨1811, "DU/1974/141"⟩, ⟨1843, "DU/2023/1234"⟩, ⟨1859, "DU/1997/776"⟩, ⟨2024, "DU/2011/1092"⟩, ⟨2028, "DU/1994/83"⟩, ⟨2342, "DU/1994/83"⟩, ⟨2447, "DU/1964/296"⟩, ⟨2531, "DU/1964/296"⟩, ⟨2567, "DU/1997/555"⟩, ⟨2619, "DU/1997/555"⟩, ⟨2645, "DU/2013/1650"⟩, ⟨2647, "DU/1999/999"⟩, ⟨2650, "DU/2013/1650"⟩, ⟨2653, "DU/2006/1043"⟩, ⟨2679, "DU/2013/1650"⟩, ⟨2679, "DU/2022/583"⟩, ⟨2782, "DU/1989/104"⟩, ⟨2792, "DU/1989/104"⟩, ⟨2801, "DU/1989/104"⟩, ⟨2811, "DU/2005/565"⟩, ⟨2823, "DU/2017/59"⟩, ⟨2845, "DU/1997/557"⟩, ⟨2901, "DU/2003/2255"⟩, ⟨2907, "DU/2013/1650"⟩, ⟨2908, "DU/1990/462"⟩, ⟨2942, "DU/2003/2255"⟩, ⟨2948, "DU/2013/1650"⟩, ⟨2949, "DU/1990/462"⟩, ⟨3012, "DU/2016/1579"⟩, ⟨3013, "DU/2017/59"⟩, ⟨3141, "DU/1995/439"⟩, ⟨3157, "DU/2005/565"⟩, ⟨3157, "DU/2023/1234"⟩, ⟨3191, "DU/2005/565"⟩, ⟨3192, "DU/2020/2320"⟩, ⟨3211, "DU/1974/141"⟩, ⟨3217, "DU/1974/141"⟩, ⟨3259, "DU/2002/1679"⟩, ⟨3289, "DU/2019/534"⟩, ⟨3290, "DU/2019/534"⟩, ⟨3296, "DU/2019/534"⟩, ⟨3313, "DU/2019/534"⟩, ⟨3314, "DU/2019/534"⟩, ⟨3327, "DU/2018/2024"⟩, ⟨3491, "DU/2002/1679"⟩, ⟨3504, "DU/2003/535"⟩, ⟨3511, "DU/2009/1240"⟩, ⟨3653, "DU/1974/141"⟩, ⟨3666, "DU/2014/1146"⟩, ⟨3666, "DU/2022/1079"⟩, ⟨3707, "DU/2009/1240"⟩, ⟨3810, "DU/2009/1240"⟩, ⟨3833, "DU/1997/741"⟩, ⟨3834, "DU/2016/2259"⟩, ⟨3836, "DU/2018/646"⟩, ⟨3878, "DU/1966/151"⟩, ⟨3913, "DU/2022/655"⟩, ⟨3942, "DU/2010/523"⟩, ⟨3956, "DU/1991/400"⟩, ⟨3957, "DU/1990/179"⟩, ⟨3958, "DU/2010/523"⟩, ⟨3959, "DU/1990/462"⟩, ⟨3964, "DU/2022/655"⟩, ⟨3975, "DU/2011/1368"⟩, ⟨4059, "DU/2019/2019"⟩, ⟨4071, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨484, "DU/2004/1001"⟩, ⟨4023, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1668

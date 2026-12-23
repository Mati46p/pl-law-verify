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
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2010/619"⟩, ⟨31, "DU/2010/618"⟩, ⟨33, "DU/2019/534"⟩, ⟨35, "DU/2018/2024"⟩, ⟨39, "DU/2017/1530"⟩, ⟨40, "DU/2010/616"⟩, ⟨41, "DU/2010/617"⟩, ⟨42, "DU/2019/447"⟩, ⟨43, "DU/2022/1459"⟩, ⟨145, "DU/1991/234"⟩, ⟨152, "DU/2006/1592"⟩, ⟨155, "DU/2016/2259"⟩, ⟨157, "DU/2006/1592"⟩, ⟨250, "DU/2016/64"⟩, ⟨367, "DU/1983/173"⟩, ⟨455, "DU/1966/151"⟩, ⟨461, "DU/1966/151"⟩, ⟨468, "DU/1983/173"⟩, ⟨469, "DU/1983/173"⟩, ⟨473, "DU/1960/168"⟩, ⟨509, "DU/1974/141"⟩, ⟨553, "DU/2011/1039"⟩, ⟨560, "DU/2009/1240"⟩, ⟨571, "DU/2011/1039"⟩, ⟨620, "DU/2016/64"⟩, ⟨669, "DU/1991/425"⟩, ⟨678, "DU/2006/1043"⟩, ⟨682, "DU/1991/425"⟩, ⟨687, "DU/2006/1043"⟩, ⟨738, "DU/2023/1234"⟩, ⟨811, "DU/1998/1118"⟩, ⟨863, "DU/2002/1679"⟩, ⟨866, "DU/2003/2255"⟩, ⟨879, "DU/1991/350"⟩, ⟨885, "DU/2002/1679"⟩, ⟨887, "DU/2004/593"⟩, ⟨889, "DU/1997/776"⟩, ⟨938, "DU/1997/484"⟩, ⟨939, "DU/2011/715"⟩, ⟨1017, "DU/1997/484"⟩, ⟨1022, "DU/2011/715"⟩, ⟨1059, "DU/1997/152"⟩, ⟨1181, "DU/1994/83"⟩, ⟨1190, "DU/1974/141"⟩, ⟨1220, "DU/1974/141"⟩, ⟨1236, "DU/1982/214"⟩, ⟨1238, "DU/2017/59"⟩, ⟨1268, "DU/1974/141"⟩, ⟨1299, "DU/1974/141"⟩, ⟨1364, "DU/1998/1118"⟩, ⟨1367, "DU/2011/235"⟩, ⟨1379, "DU/1974/141"⟩, ⟨1400, "DU/2016/2259"⟩, ⟨1424, "DU/1998/1118"⟩, ⟨1447, "DU/1994/83"⟩, ⟨1447, "DU/2003/1300"⟩, ⟨1460, "DU/2016/64"⟩, ⟨1465, "DU/2016/64"⟩, ⟨1468, "DU/2017/59"⟩, ⟨1793, "DU/1974/141"⟩, ⟨1823, "DU/2023/1234"⟩, ⟨1839, "DU/1997/776"⟩, ⟨2002, "DU/2011/1092"⟩, ⟨2006, "DU/1994/83"⟩, ⟨2316, "DU/1994/83"⟩, ⟨2422, "DU/1964/296"⟩, ⟨2505, "DU/1964/296"⟩, ⟨2540, "DU/1997/555"⟩, ⟨2592, "DU/1997/555"⟩, ⟨2605, "DU/2006/1043"⟩, ⟨2609, "DU/1991/425"⟩, ⟨2612, "DU/2006/1043"⟩, ⟨2632, "DU/2013/1650"⟩, ⟨2634, "DU/1999/999"⟩, ⟨2637, "DU/2013/1650"⟩, ⟨2640, "DU/2006/1043"⟩, ⟨2671, "DU/2013/1650"⟩, ⟨2672, "DU/1991/425"⟩, ⟨2676, "DU/2013/1650"⟩, ⟨2777, "DU/1989/104"⟩, ⟨2787, "DU/1989/104"⟩, ⟨2796, "DU/1989/104"⟩, ⟨2806, "DU/2005/565"⟩, ⟨2819, "DU/2017/59"⟩, ⟨2841, "DU/1997/557"⟩, ⟨2895, "DU/2013/1650"⟩, ⟨2896, "DU/1990/462"⟩, ⟨2925, "DU/2003/2255"⟩, ⟨2930, "DU/2013/1650"⟩, ⟨2931, "DU/1990/462"⟩, ⟨2967, "DU/2003/2255"⟩, ⟨2972, "DU/2013/1650"⟩, ⟨2973, "DU/1990/462"⟩, ⟨3054, "DU/2005/565"⟩, ⟨3061, "DU/2025/620"⟩, ⟨3066, "DU/2023/1234"⟩, ⟨3200, "DU/1995/439"⟩, ⟨3216, "DU/2005/565"⟩, ⟨3216, "DU/2023/1234"⟩, ⟨3248, "DU/2005/565"⟩, ⟨3249, "DU/2020/2320"⟩, ⟨3266, "DU/1974/141"⟩, ⟨3272, "DU/1974/141"⟩, ⟨3313, "DU/2002/1679"⟩, ⟨3342, "DU/2019/534"⟩, ⟨3343, "DU/2019/534"⟩, ⟨3349, "DU/2019/534"⟩, ⟨3365, "DU/2019/534"⟩, ⟨3366, "DU/2019/534"⟩, ⟨3541, "DU/2002/1679"⟩, ⟨3554, "DU/2003/535"⟩, ⟨3561, "DU/2009/1240"⟩, ⟨3701, "DU/1974/141"⟩, ⟨3715, "DU/2014/1146"⟩, ⟨3715, "DU/2022/1079"⟩, ⟨3756, "DU/2009/1240"⟩, ⟨3809, "DU/2009/1240"⟩, ⟨3842, "DU/2009/1240"⟩, ⟨3877, "DU/1997/741"⟩, ⟨3878, "DU/2016/2259"⟩, ⟨3880, "DU/2018/646"⟩, ⟨3919, "DU/1966/151"⟩, ⟨3954, "DU/2022/655"⟩, ⟨3981, "DU/2010/523"⟩, ⟨3996, "DU/1991/400"⟩, ⟨3997, "DU/1990/179"⟩, ⟨3998, "DU/2010/523"⟩, ⟨3999, "DU/1990/462"⟩, ⟨4004, "DU/2022/655"⟩, ⟨4014, "DU/2011/1368"⟩, ⟨4095, "DU/2019/2019"⟩, ⟨4107, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4061, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1668

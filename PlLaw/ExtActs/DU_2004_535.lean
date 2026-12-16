import PlLaw.Ext

/-! DU/2004/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2191" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2025/1203" => .obowiazujacy
  | "DU/2025/1541" => .obowiazujacy
  | "DU/2025/1811" => .obowiazujacy
  | "DU/2025/894" => .obowiazujacy
  | "DU/2025/896" => .obowiazujacy
  | "DU/2026/507" => .obowiazujacy
  | "DU/2026/846" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/1991/350"⟩, ⟨72, "DU/1997/348"⟩, ⟨88, "DU/1997/926"⟩, ⟨96, "DU/2009/11"⟩, ⟨97, "DU/2009/11"⟩, ⟨99, "DU/1997/939"⟩, ⟨100, "DU/2012/855"⟩, ⟨101, "DU/2018/1629"⟩, ⟨113, "DU/2013/888"⟩, ⟨114, "DU/2013/888"⟩, ⟨115, "DU/2013/888"⟩, ⟨116, "DU/2013/888"⟩, ⟨334, "DU/2005/565"⟩, ⟨381, "DU/1995/702"⟩, ⟨419, "DU/1995/702"⟩, ⟨423, "DU/1991/350"⟩, ⟨425, "DU/1991/350"⟩, ⟨427, "DU/2003/873"⟩, ⟨504, "DU/1995/702"⟩, ⟨515, "DU/2009/11"⟩, ⟨517, "DU/1966/151"⟩, ⟨517, "DU/1964/296"⟩, ⟨527, "DU/1999/930"⟩, ⟨876, "DU/2009/504"⟩, ⟨899, "DU/2019/2200"⟩, ⟨967, "DU/2004/622"⟩, ⟨980, "DU/2002/1679"⟩, ⟨989, "DU/2004/622"⟩, ⟨1003, "DU/2004/622"⟩, ⟨1017, "DU/2015/478"⟩, ⟨1116, "DU/2019/2019"⟩, ⟨1117, "DU/2009/100"⟩, ⟨1118, "DU/2016/1920"⟩, ⟨1119, "DU/2016/1947"⟩, ⟨1170, "DU/2004/622"⟩, ⟨1174, "DU/2016/1947"⟩, ⟨1177, "DU/2016/1947"⟩, ⟨1229, "DU/2001/27"⟩, ⟨1237, "DU/2018/2215"⟩, ⟨1241, "DU/2003/873"⟩, ⟨1263, "DU/2017/59"⟩, ⟨1267, "DU/2017/59"⟩, ⟨1274, "DU/2017/59"⟩, ⟨1299, "DU/1995/654"⟩, ⟨1308, "DU/2005/1538"⟩, ⟨1720, "DU/1997/602"⟩, ⟨1723, "DU/2003/873"⟩, ⟨1724, "DU/2003/873"⟩, ⟨2078, "DU/2018/646"⟩, ⟨2078, "DU/2011/1175"⟩, ⟨2089, "DU/2011/1175"⟩, ⟨2109, "DU/2020/2320"⟩, ⟨2110, "DU/2016/1947"⟩, ⟨2159, "DU/1964/93"⟩, ⟨2358, "DU/1995/702"⟩, ⟨2358, "DU/1997/926"⟩, ⟨2358, "DU/2018/647"⟩, ⟨2388, "DU/1995/702"⟩, ⟨2389, "DU/1995/702"⟩, ⟨2395, "DU/1995/702"⟩, ⟨2401, "DU/2018/647"⟩, ⟨2402, "DU/2018/647"⟩, ⟨2441, "DU/1995/702"⟩, ⟨2470, "DU/1997/939"⟩, ⟨2482, "DU/2018/647"⟩, ⟨2531, "DU/1992/86"⟩, ⟨2536, "DU/2018/646"⟩, ⟨2546, "DU/2018/646"⟩, ⟨2551, "DU/2018/646"⟩, ⟨2559, "DU/1992/86"⟩, ⟨2579, "DU/2005/565"⟩, ⟨2638, "DU/2009/11"⟩, ⟨2650, "DU/2006/1200"⟩, ⟨2651, "DU/2006/1199"⟩, ⟨2652, "DU/2009/11"⟩, ⟨2727, "DU/1966/151"⟩, ⟨2728, "DU/1964/296"⟩, ⟨2815, "DU/2005/565"⟩, ⟨2831, "DU/2018/2191"⟩, ⟨2839, "DU/2016/1947"⟩, ⟨3001, "DU/2018/2191"⟩, ⟨3030, "DU/1960/168"⟩, ⟨3030, "DU/2018/646"⟩, ⟨3066, "DU/2009/100"⟩, ⟨3106, "DU/1997/939"⟩, ⟨3108, "DU/1997/939"⟩, ⟨3109, "DU/1997/939"⟩, ⟨3111, "DU/2009/1240"⟩, ⟨3121, "DU/1997/939"⟩, ⟨3122, "DU/1997/939"⟩, ⟨3125, "DU/1997/939"⟩, ⟨3126, "DU/1997/939"⟩, ⟨3129, "DU/1997/939"⟩, ⟨3138, "DU/1964/93"⟩, ⟨3144, "DU/1997/939"⟩, ⟨3157, "DU/2011/1175"⟩, ⟨3158, "DU/2011/1175"⟩, ⟨3220, "DU/2005/565"⟩, ⟨3252, "DU/2011/1175"⟩, ⟨3254, "DU/2011/1175"⟩, ⟨3256, "DU/2011/1175"⟩, ⟨3257, "DU/2011/1175"⟩, ⟨3258, "DU/2011/1175"⟩, ⟨3259, "DU/2011/1175"⟩, ⟨3260, "DU/2011/1175"⟩, ⟨3261, "DU/2011/1175"⟩, ⟨3262, "DU/2011/1175"⟩, ⟨3307, "DU/1994/591"⟩, ⟨3439, "DU/2016/1947"⟩, ⟨3460, "DU/1964/93"⟩, ⟨3569, "DU/2016/1947"⟩, ⟨3666, "DU/2005/565"⟩, ⟨3786, "DU/1997/939"⟩, ⟨3878, "DU/1995/702"⟩, ⟨4086, "DU/1999/930"⟩, ⟨4132, "DU/1995/702"⟩, ⟨4190, "DU/2012/1529"⟩, ⟨4283, "DU/2022/974"⟩, ⟨4289, "DU/2015/1223"⟩, ⟨4294, "DU/2005/1538"⟩, ⟨4299, "DU/2005/1538"⟩, ⟨4300, "DU/2005/1538"⟩, ⟨4301, "DU/1997/348"⟩, ⟨4373, "DU/2009/1240"⟩, ⟨4378, "DU/2009/1240"⟩, ⟨4379, "DU/2009/1240"⟩, ⟨4397, "DU/2007/1033"⟩, ⟨4430, "DU/2022/655"⟩, ⟨4461, "DU/2009/1240"⟩, ⟨4489, "DU/2011/1175"⟩, ⟨4492, "DU/2011/1175"⟩, ⟨4586, "DU/2004/535"⟩, ⟨4586, "DU/2006/1225"⟩, ⟨4588, "DU/2007/1033"⟩, ⟨4588, "DU/2013/455"⟩, ⟨4588, "DU/2006/1045"⟩, ⟨4588, "DU/2001/1381"⟩, ⟨4588, "DU/2015/1926"⟩, ⟨4588, "DU/1994/83"⟩, ⟨4594, "DU/2006/1225"⟩, ⟨4596, "DU/2006/1225"⟩, ⟨4619, "DU/2015/1223"⟩, ⟨4619, "DU/2025/1811"⟩, ⟨4619, "DU/2026/507"⟩, ⟨4619, "DU/2025/1541"⟩, ⟨4619, "DU/2026/846"⟩, ⟨4619, "DU/2025/1203"⟩, ⟨4624, "DU/2023/1598"⟩, ⟨4631, "DU/2025/894"⟩, ⟨4632, "DU/2025/896"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/1997/117"⟩, ⟨589, "DU/1997/117"⟩, ⟨905, "DU/1997/117"⟩, ⟨908, "DU/1997/117"⟩, ⟨915, "DU/1997/117"⟩, ⟨934, "DU/1997/117"⟩, ⟨940, "DU/1997/117"⟩, ⟨944, "DU/1997/117"⟩, ⟨945, "DU/1997/117"⟩, ⟨951, "DU/1997/117"⟩, ⟨966, "DU/1997/117"⟩, ⟨1919, "DU/1997/117"⟩, ⟨4190, "DU/1997/117"⟩, ⟨4581, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_535

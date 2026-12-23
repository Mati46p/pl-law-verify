import PlLaw.Ext

/-! DU/2004/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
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
  | "DU/2026/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨43, "DU/1991/350"⟩, ⟨68, "DU/1997/348"⟩, ⟨84, "DU/1997/926"⟩, ⟨92, "DU/2009/11"⟩, ⟨93, "DU/2009/11"⟩, ⟨95, "DU/1997/939"⟩, ⟨96, "DU/2012/855"⟩, ⟨97, "DU/2018/1629"⟩, ⟨109, "DU/2013/888"⟩, ⟨110, "DU/2013/888"⟩, ⟨111, "DU/2013/888"⟩, ⟨112, "DU/2013/888"⟩, ⟨321, "DU/2005/565"⟩, ⟨368, "DU/1995/702"⟩, ⟨406, "DU/1995/702"⟩, ⟨410, "DU/1991/350"⟩, ⟨412, "DU/1991/350"⟩, ⟨414, "DU/2003/873"⟩, ⟨491, "DU/1995/702"⟩, ⟨502, "DU/2009/11"⟩, ⟨504, "DU/1966/151"⟩, ⟨504, "DU/1964/296"⟩, ⟨514, "DU/1999/930"⟩, ⟨856, "DU/2009/504"⟩, ⟨878, "DU/2019/2200"⟩, ⟨947, "DU/2004/622"⟩, ⟨961, "DU/2002/1679"⟩, ⟨970, "DU/2004/622"⟩, ⟨984, "DU/2004/622"⟩, ⟨987, "DU/2012/1529"⟩, ⟨1004, "DU/2015/478"⟩, ⟨1099, "DU/2019/2019"⟩, ⟨1100, "DU/2009/100"⟩, ⟨1101, "DU/2016/1920"⟩, ⟨1102, "DU/2016/1947"⟩, ⟨1151, "DU/2004/622"⟩, ⟨1155, "DU/2016/1947"⟩, ⟨1158, "DU/2016/1947"⟩, ⟨1208, "DU/2001/27"⟩, ⟨1216, "DU/2018/2215"⟩, ⟨1220, "DU/2003/873"⟩, ⟨1227, "DU/2011/654"⟩, ⟨1241, "DU/2026/1556"⟩, ⟨1243, "DU/2017/59"⟩, ⟨1247, "DU/2017/59"⟩, ⟨1253, "DU/2017/59"⟩, ⟨1275, "DU/1995/654"⟩, ⟨1283, "DU/2005/1538"⟩, ⟨1699, "DU/1997/602"⟩, ⟨1702, "DU/2003/873"⟩, ⟨1703, "DU/2003/873"⟩, ⟨2048, "DU/2018/646"⟩, ⟨2048, "DU/2011/1175"⟩, ⟨2059, "DU/2011/1175"⟩, ⟨2079, "DU/2020/2320"⟩, ⟨2080, "DU/2016/1947"⟩, ⟨2126, "DU/1964/93"⟩, ⟨2187, "DU/2003/873"⟩, ⟨2352, "DU/1995/702"⟩, ⟨2353, "DU/1995/702"⟩, ⟨2359, "DU/1995/702"⟩, ⟨2364, "DU/2018/647"⟩, ⟨2366, "DU/1995/702"⟩, ⟨2400, "DU/1995/702"⟩, ⟨2429, "DU/1997/939"⟩, ⟨2443, "DU/2018/647"⟩, ⟨2444, "DU/2018/647"⟩, ⟨2491, "DU/1992/86"⟩, ⟨2496, "DU/2018/646"⟩, ⟨2506, "DU/2018/646"⟩, ⟨2511, "DU/2018/646"⟩, ⟨2519, "DU/1992/86"⟩, ⟨2539, "DU/2005/565"⟩, ⟨2598, "DU/2009/11"⟩, ⟨2610, "DU/2006/1200"⟩, ⟨2611, "DU/2006/1199"⟩, ⟨2612, "DU/2009/11"⟩, ⟨2685, "DU/1966/151"⟩, ⟨2686, "DU/1964/296"⟩, ⟨2775, "DU/2005/565"⟩, ⟨2790, "DU/2018/2191"⟩, ⟨2798, "DU/2016/1947"⟩, ⟨2960, "DU/2018/2191"⟩, ⟨3019, "DU/2009/100"⟩, ⟨3058, "DU/1997/939"⟩, ⟨3060, "DU/1997/939"⟩, ⟨3061, "DU/1997/939"⟩, ⟨3063, "DU/2009/1240"⟩, ⟨3073, "DU/1997/939"⟩, ⟨3074, "DU/1997/939"⟩, ⟨3077, "DU/1997/939"⟩, ⟨3078, "DU/1997/939"⟩, ⟨3081, "DU/1997/939"⟩, ⟨3090, "DU/1964/93"⟩, ⟨3096, "DU/1997/939"⟩, ⟨3109, "DU/2011/1175"⟩, ⟨3110, "DU/2011/1175"⟩, ⟨3170, "DU/2005/565"⟩, ⟨3201, "DU/2011/1175"⟩, ⟨3203, "DU/2011/1175"⟩, ⟨3205, "DU/2011/1175"⟩, ⟨3206, "DU/2011/1175"⟩, ⟨3207, "DU/2011/1175"⟩, ⟨3208, "DU/2011/1175"⟩, ⟨3209, "DU/2011/1175"⟩, ⟨3210, "DU/2011/1175"⟩, ⟨3211, "DU/2011/1175"⟩, ⟨3256, "DU/1994/591"⟩, ⟨3383, "DU/2016/1947"⟩, ⟨3403, "DU/1964/93"⟩, ⟨3507, "DU/2016/1947"⟩, ⟨3603, "DU/2005/565"⟩, ⟨3725, "DU/1997/939"⟩, ⟨3817, "DU/1995/702"⟩, ⟨4020, "DU/1999/930"⟩, ⟨4066, "DU/1995/702"⟩, ⟨4121, "DU/2012/1529"⟩, ⟨4128, "DU/2012/1529"⟩, ⟨4233, "DU/2022/974"⟩, ⟨4238, "DU/2015/1223"⟩, ⟨4243, "DU/2005/1538"⟩, ⟨4248, "DU/2005/1538"⟩, ⟨4249, "DU/2005/1538"⟩, ⟨4250, "DU/1997/348"⟩, ⟨4322, "DU/2009/1240"⟩, ⟨4327, "DU/2009/1240"⟩, ⟨4328, "DU/2009/1240"⟩, ⟨4329, "DU/2009/1240"⟩, ⟨4347, "DU/2007/1033"⟩, ⟨4377, "DU/2022/655"⟩, ⟨4408, "DU/2009/1240"⟩, ⟨4434, "DU/2011/1175"⟩, ⟨4437, "DU/2011/1175"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/1997/117"⟩, ⟨575, "DU/1997/117"⟩, ⟨883, "DU/1997/117"⟩, ⟨886, "DU/1997/117"⟩, ⟨893, "DU/1997/117"⟩, ⟨911, "DU/1997/117"⟩, ⟨918, "DU/1997/117"⟩, ⟨922, "DU/1997/117"⟩, ⟨923, "DU/1997/117"⟩, ⟨929, "DU/1997/117"⟩, ⟨946, "DU/1997/117"⟩, ⟨1895, "DU/1997/117"⟩, ⟨4530, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_535

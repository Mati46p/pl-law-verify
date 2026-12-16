import PlLaw.Ext

/-! DU/1991/400: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_400
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2020/2320"⟩, ⟨60, "DU/1996/491"⟩, ⟨82, "DU/1991/351"⟩, ⟨101, "DU/2024/1907"⟩, ⟨107, "DU/2024/1907"⟩, ⟨146, "DU/1998/578"⟩, ⟨163, "DU/2024/1907"⟩, ⟨187, "DU/1996/491"⟩, ⟨192, "DU/1992/450"⟩, ⟨194, "DU/2010/1228"⟩, ⟨207, "DU/2018/1668"⟩, ⟨211, "DU/2010/618"⟩, ⟨212, "DU/1991/493"⟩, ⟨212, "DU/1997/24"⟩, ⟨224, "DU/1991/351"⟩, ⟨233, "DU/1991/351"⟩, ⟨234, "DU/1991/351"⟩, ⟨235, "DU/2021/2490"⟩, ⟨270, "DU/2001/627"⟩, ⟨271, "DU/1998/578"⟩, ⟨274, "DU/2018/646"⟩, ⟨280, "DU/2001/627"⟩, ⟨280, "DU/2024/1907"⟩, ⟨285, "DU/2015/881"⟩, ⟨290, "DU/2001/627"⟩, ⟨290, "DU/2024/1907"⟩, ⟨321, "DU/2013/21"⟩, ⟨328, "DU/2018/646"⟩, ⟨337, "DU/2024/1907"⟩, ⟨394, "DU/1974/141"⟩, ⟨463, "DU/2018/1668"⟩, ⟨474, "DU/1974/141"⟩, ⟨479, "DU/1974/141"⟩, ⟨494, "DU/2014/616"⟩, ⟨532, "DU/2018/1668"⟩, ⟨532, "DU/2017/59"⟩, ⟨591, "DU/1991/351"⟩, ⟨593, "DU/1991/351"⟩, ⟨595, "DU/1996/491"⟩, ⟨596, "DU/1991/351"⟩, ⟨602, "DU/1991/351"⟩, ⟨762, "DU/2004/2135"⟩, ⟨783, "DU/2021/464"⟩, ⟨786, "DU/2011/1203"⟩, ⟨920, "DU/1991/351"⟩, ⟨922, "DU/2019/2019"⟩, ⟨930, "DU/1991/234"⟩, ⟨931, "DU/1991/234"⟩, ⟨933, "DU/2004/2135"⟩, ⟨940, "DU/1982/230"⟩, ⟨995, "DU/2008/1570"⟩, ⟨999, "DU/1998/887"⟩, ⟨1005, "DU/1998/1118"⟩, ⟨1073, "DU/1991/351"⟩, ⟨1074, "DU/1991/351"⟩, ⟨1075, "DU/1974/141"⟩, ⟨1097, "DU/1974/141"⟩, ⟨1171, "DU/1974/141"⟩, ⟨1178, "DU/1991/234"⟩, ⟨1182, "DU/1974/141"⟩, ⟨1192, "DU/1974/141"⟩, ⟨1216, "DU/1996/491"⟩, ⟨1308, "DU/1994/214"⟩, ⟨1313, "DU/1989/163"⟩, ⟨1349, "DU/1964/93"⟩, ⟨1349, "DU/2001/733"⟩, ⟨1381, "DU/1994/214"⟩, ⟨1440, "DU/1974/141"⟩, ⟨1441, "DU/1974/141"⟩, ⟨1442, "DU/1999/636"⟩, ⟨1488, "DU/2018/1668"⟩, ⟨1496, "DU/1994/214"⟩, ⟨1563, "DU/1998/1118"⟩, ⟨1568, "DU/1974/141"⟩, ⟨1569, "DU/1974/141"⟩, ⟨1570, "DU/1974/141"⟩, ⟨1571, "DU/1974/141"⟩, ⟨1572, "DU/1974/141"⟩, ⟨1573, "DU/1974/141"⟩, ⟨1577, "DU/2003/2255"⟩, ⟨1581, "DU/1999/636"⟩, ⟨1586, "DU/2011/235"⟩, ⟨1609, "DU/1999/636"⟩, ⟨1616, "DU/1999/636"⟩, ⟨1617, "DU/1999/636"⟩, ⟨1686, "DU/1964/93"⟩, ⟨1842, "DU/1991/351"⟩, ⟨1846, "DU/1994/214"⟩, ⟨1867, "DU/1997/724"⟩, ⟨1888, "DU/1997/724"⟩, ⟨1891, "DU/1964/93"⟩, ⟨1902, "DU/1997/724"⟩, ⟨1905, "DU/1997/724"⟩, ⟨1931, "DU/2002/1679"⟩, ⟨1960, "DU/2024/1907"⟩, ⟨1972, "DU/2024/1871"⟩, ⟨1974, "DU/2001/1382"⟩, ⟨1975, "DU/2024/1473"⟩, ⟨1976, "DU/2024/1717"⟩, ⟨1979, "DU/1998/1118"⟩, ⟨1982, "DU/2025/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1943, "DU/1990/19"⟩, ⟨1978, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_400

import PlLaw.Ext

/-! DU/1991/400: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_400
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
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
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2020/2320"⟩, ⟨61, "DU/1996/491"⟩, ⟨83, "DU/1991/351"⟩, ⟨103, "DU/2024/1907"⟩, ⟨113, "DU/2024/1907"⟩, ⟨152, "DU/1998/578"⟩, ⟨170, "DU/2024/1907"⟩, ⟨194, "DU/1996/491"⟩, ⟨199, "DU/1992/450"⟩, ⟨201, "DU/2010/1228"⟩, ⟨214, "DU/2018/1668"⟩, ⟨218, "DU/2010/618"⟩, ⟨219, "DU/1991/493"⟩, ⟨219, "DU/1997/24"⟩, ⟨231, "DU/1991/351"⟩, ⟨240, "DU/1991/351"⟩, ⟨241, "DU/1991/351"⟩, ⟨242, "DU/2021/2490"⟩, ⟨277, "DU/2001/627"⟩, ⟨278, "DU/1998/578"⟩, ⟨281, "DU/2018/646"⟩, ⟨287, "DU/2001/627"⟩, ⟨288, "DU/2024/1907"⟩, ⟨293, "DU/2015/881"⟩, ⟨299, "DU/2001/627"⟩, ⟨300, "DU/2024/1907"⟩, ⟨330, "DU/2013/21"⟩, ⟨337, "DU/2018/646"⟩, ⟨345, "DU/2024/1907"⟩, ⟨400, "DU/1974/141"⟩, ⟨469, "DU/2018/1668"⟩, ⟨480, "DU/1974/141"⟩, ⟨485, "DU/1974/141"⟩, ⟨500, "DU/2014/616"⟩, ⟨537, "DU/2018/1668"⟩, ⟨537, "DU/2017/59"⟩, ⟨595, "DU/1991/351"⟩, ⟨597, "DU/1991/351"⟩, ⟨599, "DU/1996/491"⟩, ⟨600, "DU/1991/351"⟩, ⟨606, "DU/1991/351"⟩, ⟨766, "DU/2004/2135"⟩, ⟨786, "DU/2021/464"⟩, ⟨789, "DU/2011/1203"⟩, ⟨921, "DU/1991/351"⟩, ⟨923, "DU/2019/2019"⟩, ⟨931, "DU/1991/234"⟩, ⟨932, "DU/1991/234"⟩, ⟨934, "DU/2004/2135"⟩, ⟨941, "DU/1982/230"⟩, ⟨994, "DU/2008/1570"⟩, ⟨998, "DU/1998/887"⟩, ⟨1004, "DU/1998/1118"⟩, ⟨1031, "DU/1994/214"⟩, ⟨1069, "DU/1991/351"⟩, ⟨1070, "DU/1991/351"⟩, ⟨1071, "DU/1974/141"⟩, ⟨1092, "DU/1974/141"⟩, ⟨1167, "DU/1974/141"⟩, ⟨1174, "DU/1991/234"⟩, ⟨1178, "DU/1974/141"⟩, ⟨1188, "DU/1974/141"⟩, ⟨1212, "DU/1996/491"⟩, ⟨1260, "DU/1960/168"⟩, ⟨1276, "DU/2015/1322"⟩, ⟨1277, "DU/1995/433"⟩, ⟨1344, "DU/1964/93"⟩, ⟨1344, "DU/2001/733"⟩, ⟨1366, "DU/1991/234"⟩, ⟨1392, "DU/1997/776"⟩, ⟨1396, "DU/2001/733"⟩, ⟨1397, "DU/1966/151"⟩, ⟨1459, "DU/1994/214"⟩, ⟨1497, "DU/2021/2333"⟩, ⟨1519, "DU/1974/141"⟩, ⟨1520, "DU/1974/141"⟩, ⟨1521, "DU/1999/636"⟩, ⟨1567, "DU/2018/1668"⟩, ⟨1575, "DU/1994/214"⟩, ⟨1601, "DU/2018/1560"⟩, ⟨1602, "DU/2021/2333"⟩, ⟨1650, "DU/1998/1118"⟩, ⟨1655, "DU/1974/141"⟩, ⟨1656, "DU/1974/141"⟩, ⟨1657, "DU/1974/141"⟩, ⟨1658, "DU/1974/141"⟩, ⟨1659, "DU/1974/141"⟩, ⟨1660, "DU/1974/141"⟩, ⟨1664, "DU/2003/2255"⟩, ⟨1668, "DU/1999/636"⟩, ⟨1673, "DU/2011/235"⟩, ⟨1695, "DU/1999/636"⟩, ⟨1696, "DU/1999/636"⟩, ⟨1700, "DU/1999/636"⟩, ⟨1702, "DU/1999/636"⟩, ⟨1703, "DU/1999/636"⟩, ⟨1745, "DU/2002/1679"⟩, ⟨1785, "DU/1964/93"⟩, ⟨1934, "DU/1991/351"⟩, ⟨1941, "DU/1991/351"⟩, ⟨1945, "DU/1994/214"⟩, ⟨1966, "DU/1997/724"⟩, ⟨1987, "DU/1997/724"⟩, ⟨1990, "DU/1964/93"⟩, ⟨2001, "DU/1997/724"⟩, ⟨2004, "DU/1997/724"⟩, ⟨2029, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2041, "DU/1990/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_400

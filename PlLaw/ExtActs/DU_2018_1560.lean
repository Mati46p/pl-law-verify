import PlLaw.Ext

/-! DU/2018/1560: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1560
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2020/2320"⟩, ⟨22, "DU/2014/827"⟩, ⟨24, "DU/2002/1204"⟩, ⟨35, "DU/1994/591"⟩, ⟨35, "DU/2009/1240"⟩, ⟨38, "DU/2018/1668"⟩, ⟨48, "DU/2024/1221"⟩, ⟨49, "DU/2024/1221"⟩, ⟨57, "DU/2005/565"⟩, ⟨103, "DU/2011/789"⟩, ⟨111, "DU/2011/789"⟩, ⟨114, "DU/1997/43"⟩, ⟨124, "DU/2001/18"⟩, ⟨125, "DU/2001/18"⟩, ⟨126, "DU/2001/18"⟩, ⟨127, "DU/2001/18"⟩, ⟨128, "DU/2002/676"⟩, ⟨176, "DU/2001/1198"⟩, ⟨176, "DU/2021/1641"⟩, ⟨201, "DU/1960/168"⟩, ⟨203, "DU/1960/168"⟩, ⟨209, "DU/1997/553"⟩, ⟨264, "DU/2021/1641"⟩, ⟨269, "DU/1960/168"⟩, ⟨273, "DU/1960/168"⟩, ⟨296, "DU/2016/2259"⟩, ⟨336, "DU/2018/1668"⟩, ⟨412, "DU/1997/740"⟩, ⟨422, "DU/1983/173"⟩, ⟨495, "DU/2016/542"⟩, ⟨506, "DU/2011/1092"⟩, ⟨507, "DU/1995/59"⟩, ⟨513, "DU/2007/590"⟩, ⟨545, "DU/1964/296"⟩, ⟨546, "DU/2023/1703"⟩, ⟨555, "DU/1990/95"⟩, ⟨555, "DU/1998/578"⟩, ⟨555, "DU/1998/576"⟩, ⟨557, "DU/1997/43"⟩, ⟨558, "DU/1997/43"⟩, ⟨559, "DU/1990/95"⟩, ⟨599, "DU/2007/590"⟩, ⟨627, "DU/2022/655"⟩, ⟨631, "DU/2009/1240"⟩, ⟨632, "DU/2009/1240"⟩, ⟨642, "DU/1997/43"⟩, ⟨649, "DU/2023/1703"⟩, ⟨650, "DU/2023/1703"⟩, ⟨652, "DU/2009/1240"⟩, ⟨659, "DU/2019/1572"⟩, ⟨661, "DU/2007/590"⟩, ⟨662, "DU/2007/590"⟩, ⟨685, "DU/2022/655"⟩, ⟨706, "DU/2016/904"⟩, ⟨707, "DU/2006/709"⟩, ⟨772, "DU/2007/590"⟩, ⟨777, "DU/2007/590"⟩, ⟨790, "DU/2016/904"⟩, ⟨795, "DU/2002/676"⟩, ⟨796, "DU/2010/1228"⟩, ⟨819, "DU/1997/553"⟩, ⟨835, "DU/2001/1198"⟩, ⟨836, "DU/2021/1641"⟩, ⟨846, "DU/2024/1221"⟩, ⟨922, "DU/2016/781"⟩, ⟨1002, "DU/2016/2259"⟩, ⟨1007, "DU/1960/168"⟩, ⟨1052, "DU/2002/1386"⟩, ⟨1056, "DU/2009/1240"⟩, ⟨1083, "DU/2009/1240"⟩, ⟨1092, "DU/2019/125"⟩, ⟨1095, "DU/2007/590"⟩, ⟨1099, "DU/2005/565"⟩, ⟨1223, "DU/1960/168"⟩, ⟨1281, "DU/1960/168"⟩, ⟨1326, "DU/2018/646"⟩, ⟨1327, "DU/2011/1092"⟩, ⟨1328, "DU/2011/1092"⟩, ⟨1371, "DU/2016/177"⟩, ⟨1372, "DU/2001/1070"⟩, ⟨1397, "DU/2018/646"⟩, ⟨1465, "DU/2024/1221"⟩, ⟨1471, "DU/2021/2333"⟩, ⟨1542, "DU/1960/168"⟩, ⟨1544, "DU/1998/1118"⟩, ⟨1544, "DU/1960/168"⟩, ⟨1550, "DU/1960/168"⟩, ⟨1574, "DU/1994/591"⟩, ⟨1585, "DU/2019/2019"⟩, ⟨1586, "DU/2019/2019"⟩, ⟨1606, "DU/1960/168"⟩, ⟨1614, "DU/1960/168"⟩, ⟨1661, "DU/2002/1301"⟩, ⟨1801, "DU/2021/2333"⟩, ⟨1802, "DU/2021/2333"⟩, ⟨1806, "DU/1960/168"⟩, ⟨1821, "DU/1960/168"⟩, ⟨1824, "DU/1960/168"⟩, ⟨1825, "DU/1960/168"⟩, ⟨1826, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1560

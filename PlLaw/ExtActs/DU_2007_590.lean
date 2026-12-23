import PlLaw.Ext

/-! DU/2007/590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | "DU/2026/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1997/555"⟩, ⟨44, "DU/2016/904"⟩, ⟨63, "DU/2016/542"⟩, ⟨63, "DU/2002/1386"⟩, ⟨64, "DU/2002/1386"⟩, ⟨65, "DU/2002/1386"⟩, ⟨93, "DU/2002/558"⟩, ⟨151, "DU/2018/1560"⟩, ⟨369, "DU/1994/414"⟩, ⟨372, "DU/1994/414"⟩, ⟨379, "DU/1994/414"⟩, ⟨389, "DU/1994/414"⟩, ⟨412, "DU/2010/1228"⟩, ⟨419, "DU/2000/1158"⟩, ⟨442, "DU/2018/1560"⟩, ⟨486, "DU/2018/1560"⟩, ⟨492, "DU/2002/1112"⟩, ⟨493, "DU/2008/1055"⟩, ⟨494, "DU/2013/628"⟩, ⟨544, "DU/2018/1560"⟩, ⟨555, "DU/2018/1560"⟩, ⟨556, "DU/2018/1560"⟩, ⟨601, "DU/2018/1560"⟩, ⟨602, "DU/2001/1198"⟩, ⟨602, "DU/2021/1641"⟩, ⟨621, "DU/2018/1560"⟩, ⟨626, "DU/1991/131"⟩, ⟨649, "DU/2018/1560"⟩, ⟨653, "DU/2018/1560"⟩, ⟨659, "DU/2018/1560"⟩, ⟨663, "DU/2018/1560"⟩, ⟨678, "DU/2018/1560"⟩, ⟨695, "DU/2002/1386"⟩, ⟨700, "DU/2000/1158"⟩, ⟨710, "DU/2018/1560"⟩, ⟨717, "DU/1983/173"⟩, ⟨730, "DU/2018/1560"⟩, ⟨731, "DU/2018/1560"⟩, ⟨780, "DU/2018/1560"⟩, ⟨781, "DU/2018/1560"⟩, ⟨873, "DU/2018/646"⟩, ⟨874, "DU/2011/1092"⟩, ⟨951, "DU/2021/2333"⟩, ⟨953, "DU/2018/1560"⟩, ⟨954, "DU/2018/1560"⟩, ⟨955, "DU/2018/1560"⟩, ⟨959, "DU/2018/1560"⟩, ⟨975, "DU/1960/168"⟩, ⟨989, "DU/1997/943"⟩, ⟨1002, "DU/2009/1240"⟩, ⟨1015, "DU/1960/168"⟩, ⟨1028, "DU/2002/1270"⟩, ⟨1029, "DU/2002/1270"⟩, ⟨1046, "DU/2019/2019"⟩, ⟨1052, "DU/2019/2019"⟩, ⟨1133, "DU/2018/1560"⟩, ⟨1134, "DU/2024/1907"⟩, ⟨1259, "DU/2015/1485"⟩, ⟨1260, "DU/2001/627"⟩, ⟨1317, "DU/2015/1485"⟩, ⟨1325, "DU/2024/1221"⟩, ⟨1364, "DU/2025/1795"⟩, ⟨1367, "DU/2025/1795"⟩, ⟨1371, "DU/1999/549"⟩, ⟨1374, "DU/2025/1795"⟩, ⟨1387, "DU/2009/1240"⟩, ⟨1387, "DU/2024/1572"⟩, ⟨1389, "DU/2018/1560"⟩, ⟨1396, "DU/2002/558"⟩, ⟨1401, "DU/2026/815"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_590

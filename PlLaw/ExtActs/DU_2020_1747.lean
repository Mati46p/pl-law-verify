import PlLaw.Ext

/-! DU/2020/1747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2014/301" => .obowiazujacy
  | "DU/2017/510" => .uchylony
  | "DU/2018/203" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1180" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/2355" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2019/912" => .obowiazujacy
  | "DU/2020/106" => .uchylony
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1123" => .uchylony
  | "DU/2020/122" => .uchylony
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1430" => .uchylony
  | "DU/2020/1478" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/266" => .uchylony
  | "DU/2020/278" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/292" => .uchylony
  | "DU/2020/305" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/326" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/400" => .obowiazujacy
  | "DU/2020/462" => .obowiazujacy
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/72" => .uchylony
  | "DU/2020/722" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/998" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1087"⟩, ⟨0, "DU/1994/627"⟩, ⟨4, "DU/2020/1086"⟩, ⟨4, "DU/1997/44"⟩, ⟨5, "DU/2020/568"⟩, ⟨5, "DU/2020/1086"⟩, ⟨5, "DU/1997/484"⟩, ⟨9, "DU/2020/400"⟩, ⟨9, "DU/2020/462"⟩, ⟨9, "DU/2000/948"⟩, ⟨12, "DU/2020/568"⟩, ⟨12, "DU/2020/1065"⟩, ⟨12, "DU/2020/1106"⟩, ⟨12, "DU/2004/535"⟩, ⟨15, "DU/2019/1123"⟩, ⟨15, "DU/2020/462"⟩, ⟨15, "DU/2006/61"⟩, ⟨18, "DU/2005/2251"⟩, ⟨19, "DU/2009/11"⟩, ⟨27, "DU/2020/568"⟩, ⟨27, "DU/2011/235"⟩, ⟨31, "DU/2018/398"⟩, ⟨31, "DU/2018/650"⟩, ⟨31, "DU/2019/55"⟩, ⟨31, "DU/2019/1214"⟩, ⟨31, "DU/2019/2355"⟩, ⟨31, "DU/2020/288"⟩, ⟨32, "DU/2018/2161"⟩, ⟨36, "DU/2019/55"⟩, ⟨36, "DU/2019/912"⟩, ⟨36, "DU/2019/1214"⟩, ⟨36, "DU/2019/1802"⟩, ⟨39, "DU/2019/1123"⟩, ⟨39, "DU/2020/875"⟩, ⟨39, "DU/2020/1565"⟩, ⟨49, "DU/2019/1180"⟩, ⟨49, "DU/2020/568"⟩, ⟨50, "DU/2019/1924"⟩, ⟨50, "DU/2020/284"⟩, ⟨51, "DU/2019/1820"⟩, ⟨51, "DU/2020/875"⟩, ⟨51, "DU/2020/1086"⟩, ⟨52, "DU/2020/374"⟩, ⟨74, "DU/2020/568"⟩, ⟨74, "DU/2020/695"⟩, ⟨74, "DU/2020/1086"⟩, ⟨74, "DU/2020/1262"⟩, ⟨74, "DU/2020/1478"⟩, ⟨80, "DU/2020/567"⟩, ⟨80, "DU/2020/695"⟩, ⟨80, "DU/2020/1493"⟩, ⟨83, "DU/2020/1610"⟩, ⟨83, "DU/1991/400"⟩, ⟨84, "DU/2020/321"⟩, ⟨84, "DU/2020/568"⟩, ⟨84, "DU/2020/695"⟩, ⟨84, "DU/2020/875"⟩, ⟨84, "DU/2020/1291"⟩, ⟨84, "DU/1998/887"⟩, ⟨85, "DU/2020/1610"⟩, ⟨85, "DU/1990/462"⟩, ⟨86, "DU/1990/462"⟩, ⟨89, "DU/1991/400"⟩, ⟨91, "DU/2009/1240"⟩, ⟨92, "DU/2009/1240"⟩, ⟨93, "DU/2009/1240"⟩, ⟨95, "DU/2020/374"⟩, ⟨96, "DU/2020/374"⟩, ⟨102, "DU/2009/1240"⟩, ⟨103, "DU/2009/1240"⟩, ⟨104, "DU/2020/1087"⟩, ⟨104, "DU/1994/627"⟩, ⟨108, "DU/1994/627"⟩, ⟨110, "DU/2020/374"⟩, ⟨112, "DU/2020/374"⟩, ⟨117, "DU/2014/301"⟩, ⟨118, "DU/2014/301"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/72"⟩, ⟨0, "DU/2020/278"⟩, ⟨4, "DU/2020/998"⟩, ⟨5, "DU/2020/122"⟩, ⟨9, "DU/2020/292"⟩, ⟨12, "DU/2020/106"⟩, ⟨15, "DU/2017/510"⟩, ⟨18, "DU/2018/203"⟩, ⟨19, "DU/2020/722"⟩, ⟨27, "DU/2020/326"⟩, ⟨32, "DU/2020/1430"⟩, ⟨83, "DU/2020/1123"⟩, ⟨84, "DU/2020/266"⟩, ⟨85, "DU/2020/305"⟩, ⟨91, "DU/2019/869"⟩, ⟨104, "DU/2020/72"⟩, ⟨104, "DU/2020/278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1747

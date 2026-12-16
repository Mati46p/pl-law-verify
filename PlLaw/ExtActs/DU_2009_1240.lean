import PlLaw.Ext

/-! DU/2009/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2010/835" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1756" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/1180" => .obowiazujacy
  | "DU/2025/39" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2003/873"⟩, ⟨38, "DU/2016/2261"⟩, ⟨51, "DU/2006/1658"⟩, ⟨137, "DU/2017/59"⟩, ⟨323, "DU/1994/591"⟩, ⟨430, "DU/2005/565"⟩, ⟨431, "DU/2001/1198"⟩, ⟨432, "DU/2019/2019"⟩, ⟨443, "DU/2001/1198"⟩, ⟨450, "DU/2021/464"⟩, ⟨623, "DU/2023/1429"⟩, ⟨624, "DU/2024/858"⟩, ⟨627, "DU/2023/658"⟩, ⟨629, "DU/2019/1622"⟩, ⟨630, "DU/2023/1407"⟩, ⟨632, "DU/2024/1907"⟩, ⟨632, "DU/2011/1203"⟩, ⟨661, "DU/1990/95"⟩, ⟨661, "DU/1998/578"⟩, ⟨661, "DU/1998/576"⟩, ⟨679, "DU/1990/95"⟩, ⟨723, "DU/2013/403"⟩, ⟨731, "DU/2013/403"⟩, ⟨757, "DU/2004/593"⟩, ⟨757, "DU/2006/1658"⟩, ⟨757, "DU/2022/1079"⟩, ⟨759, "DU/2023/1273"⟩, ⟨759, "DU/2015/1358"⟩, ⟨759, "DU/2009/619"⟩, ⟨767, "DU/1964/93"⟩, ⟨768, "DU/1964/93"⟩, ⟨770, "DU/1997/555"⟩, ⟨802, "DU/1964/93"⟩, ⟨823, "DU/1960/168"⟩, ⟨823, "DU/1997/926"⟩, ⟨824, "DU/1960/168"⟩, ⟨907, "DU/2018/649"⟩, ⟨962, "DU/2016/177"⟩, ⟨978, "DU/1997/938"⟩, ⟨993, "DU/1997/776"⟩, ⟨996, "DU/2010/835"⟩, ⟨997, "DU/1985/60"⟩, ⟨998, "DU/2003/721"⟩, ⟨1179, "DU/2004/2135"⟩, ⟨1180, "DU/2004/2135"⟩, ⟨1183, "DU/2020/568"⟩, ⟨1184, "DU/2020/568"⟩, ⟨1185, "DU/2020/568"⟩, ⟨1186, "DU/2022/583"⟩, ⟨1187, "DU/2022/583"⟩, ⟨1188, "DU/2022/583"⟩, ⟨1189, "DU/2020/568"⟩, ⟨1189, "DU/2022/583"⟩, ⟨1209, "DU/2025/39"⟩, ⟨1445, "DU/2009/100"⟩, ⟨1447, "DU/2009/100"⟩, ⟨1450, "DU/2019/2019"⟩, ⟨1518, "DU/1999/1255"⟩, ⟨1688, "DU/2022/655"⟩, ⟨1858, "DU/2022/655"⟩, ⟨1925, "DU/2009/619"⟩, ⟨1934, "DU/2023/1273"⟩, ⟨1934, "DU/2009/619"⟩, ⟨1941, "DU/2023/1273"⟩, ⟨1941, "DU/2009/619"⟩, ⟨1957, "DU/2023/1273"⟩, ⟨1957, "DU/2015/1358"⟩, ⟨1958, "DU/2009/619"⟩, ⟨1992, "DU/1997/939"⟩, ⟨1994, "DU/1997/939"⟩, ⟨1995, "DU/1997/939"⟩, ⟨2049, "DU/2023/1273"⟩, ⟨2049, "DU/2015/1358"⟩, ⟨2088, "DU/2009/619"⟩, ⟨2088, "DU/2023/1273"⟩, ⟨2131, "DU/2011/235"⟩, ⟨2182, "DU/1985/60"⟩, ⟨2206, "DU/2003/873"⟩, ⟨2228, "DU/2017/59"⟩, ⟨2402, "DU/1990/95"⟩, ⟨2441, "DU/2015/238"⟩, ⟨2450, "DU/2001/1198"⟩, ⟨2471, "DU/2003/873"⟩, ⟨2621, "DU/2017/1529"⟩, ⟨2692, "DU/2016/1947"⟩, ⟨2693, "DU/1995/59"⟩, ⟨2763, "DU/2009/1241"⟩, ⟨2764, "DU/2025/39"⟩, ⟨2770, "DU/2021/2054"⟩, ⟨2773, "DU/2024/1572"⟩, ⟨2775, "DU/2024/1907"⟩, ⟨2776, "DU/2025/1180"⟩, ⟨2829, "DU/2024/1756"⟩, ⟨2831, "DU/2024/1717"⟩, ⟨2834, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1240

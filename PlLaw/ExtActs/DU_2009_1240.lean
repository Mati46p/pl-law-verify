import PlLaw.Ext

/-! DU/2009/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2010/835" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/39" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | "DU/2026/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2003/873"⟩, ⟨37, "DU/2016/2261"⟩, ⟨50, "DU/2006/1658"⟩, ⟨52, "DU/2015/349"⟩, ⟨138, "DU/2017/59"⟩, ⟨321, "DU/1994/591"⟩, ⟨433, "DU/2019/2019"⟩, ⟨441, "DU/2021/464"⟩, ⟨443, "DU/2019/2019"⟩, ⟨444, "DU/2019/2019"⟩, ⟨448, "DU/2007/343"⟩, ⟨449, "DU/2007/590"⟩, ⟨450, "DU/2004/2135"⟩, ⟨463, "DU/2001/1198"⟩, ⟨610, "DU/1984/97"⟩, ⟨655, "DU/2023/1429"⟩, ⟨656, "DU/2024/858"⟩, ⟨657, "DU/2026/1556"⟩, ⟨660, "DU/2023/658"⟩, ⟨662, "DU/2021/2490"⟩, ⟨663, "DU/2011/1241"⟩, ⟨665, "DU/2019/1622"⟩, ⟨666, "DU/2023/1407"⟩, ⟨670, "DU/2024/1907"⟩, ⟨671, "DU/2011/1203"⟩, ⟨700, "DU/1990/95"⟩, ⟨700, "DU/1998/578"⟩, ⟨700, "DU/1998/576"⟩, ⟨700, "DU/2017/730"⟩, ⟨700, "DU/2026/912"⟩, ⟨718, "DU/1990/95"⟩, ⟨718, "DU/2017/730"⟩, ⟨762, "DU/2013/403"⟩, ⟨763, "DU/2013/403"⟩, ⟨770, "DU/2013/403"⟩, ⟨796, "DU/2004/593"⟩, ⟨796, "DU/2006/1658"⟩, ⟨796, "DU/2022/1079"⟩, ⟨798, "DU/2023/1273"⟩, ⟨798, "DU/2015/1358"⟩, ⟨798, "DU/2009/619"⟩, ⟨806, "DU/1964/93"⟩, ⟨807, "DU/1964/93"⟩, ⟨809, "DU/1997/555"⟩, ⟨841, "DU/1964/93"⟩, ⟨860, "DU/1960/168"⟩, ⟨860, "DU/1997/926"⟩, ⟨861, "DU/1960/168"⟩, ⟨943, "DU/2018/649"⟩, ⟨1004, "DU/2016/177"⟩, ⟨1020, "DU/1997/938"⟩, ⟨1035, "DU/1997/776"⟩, ⟨1038, "DU/2010/835"⟩, ⟨1039, "DU/1985/60"⟩, ⟨1040, "DU/2003/721"⟩, ⟨1231, "DU/2022/655"⟩, ⟨1244, "DU/2025/39"⟩, ⟨1498, "DU/2007/343"⟩, ⟨1499, "DU/2007/590"⟩, ⟨1511, "DU/1997/943"⟩, ⟨1538, "DU/2009/100"⟩, ⟨1540, "DU/2009/100"⟩, ⟨1541, "DU/2016/1920"⟩, ⟨1543, "DU/2019/2019"⟩, ⟨1614, "DU/1999/1255"⟩, ⟨1742, "DU/1999/1255"⟩, ⟨1802, "DU/2022/655"⟩, ⟨1975, "DU/2022/655"⟩, ⟨2046, "DU/2009/619"⟩, ⟨2054, "DU/2023/1273"⟩, ⟨2054, "DU/2009/619"⟩, ⟨2060, "DU/2023/1273"⟩, ⟨2060, "DU/2009/619"⟩, ⟨2076, "DU/2023/1273"⟩, ⟨2076, "DU/2015/1358"⟩, ⟨2077, "DU/2009/619"⟩, ⟨2111, "DU/1997/939"⟩, ⟨2113, "DU/1997/939"⟩, ⟨2114, "DU/1997/939"⟩, ⟨2167, "DU/2023/1273"⟩, ⟨2167, "DU/2015/1358"⟩, ⟨2205, "DU/2009/619"⟩, ⟨2205, "DU/2023/1273"⟩, ⟨2243, "DU/2016/1947"⟩, ⟨2245, "DU/2011/235"⟩, ⟨2295, "DU/1985/60"⟩, ⟨2319, "DU/2003/873"⟩, ⟨2341, "DU/2017/59"⟩, ⟨2519, "DU/1990/95"⟩, ⟨2557, "DU/2015/238"⟩, ⟨2566, "DU/2001/1198"⟩, ⟨2587, "DU/2003/873"⟩, ⟨2646, "DU/1964/93"⟩, ⟨2743, "DU/2017/1529"⟩, ⟨2814, "DU/2016/1947"⟩, ⟨2815, "DU/1995/59"⟩, ⟨2886, "DU/1997/553"⟩, ⟨2888, "DU/1997/776"⟩, ⟨2953, "DU/1997/553"⟩, ⟨3064, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1240

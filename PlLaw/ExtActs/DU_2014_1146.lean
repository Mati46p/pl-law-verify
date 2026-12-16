import PlLaw.Ext

/-! DU/2014/1146: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1146
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/1431" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/362" => .uchylony
  | "DU/2019/1167" => .uchylony
  | "DU/2019/1295" => .uchylony
  | "DU/2019/1429" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1563" => .uchylony
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/162" => .uchylony
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1815" => .obowiazujacy
  | "DU/2019/1843" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2019/506" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/688" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2019/934" => .obowiazujacy
  | "DU/2020/106" => .uchylony
  | "DU/2020/122" => .uchylony
  | "DU/2020/256" => .uchylony
  | "DU/2020/266" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/1146"⟩, ⟨1, "DU/2018/1544"⟩, ⟨1, "DU/2019/60"⟩, ⟨1, "DU/2019/934"⟩, ⟨2, "DU/2019/730"⟩, ⟨3, "DU/2019/1572"⟩, ⟨4, "DU/2019/2020"⟩, ⟨5, "DU/2020/568"⟩, ⟨7, "DU/2018/1544"⟩, ⟨7, "DU/2019/60"⟩, ⟨7, "DU/2019/934"⟩, ⟨8, "DU/2019/730"⟩, ⟨9, "DU/2019/1572"⟩, ⟨10, "DU/2019/2020"⟩, ⟨11, "DU/2020/568"⟩, ⟨16, "DU/2019/2020"⟩, ⟨16, "DU/2006/1658"⟩, ⟨36, "DU/2006/1658"⟩, ⟨38, "DU/2006/1658"⟩, ⟨48, "DU/2009/1240"⟩, ⟨49, "DU/2009/1240"⟩, ⟨55, "DU/2009/1240"⟩, ⟨57, "DU/2009/1240"⟩, ⟨87, "DU/2005/759"⟩, ⟨88, "DU/2020/568"⟩, ⟨88, "DU/2015/1240"⟩, ⟨89, "DU/2019/1570"⟩, ⟨89, "DU/2019/2020"⟩, ⟨89, "DU/2020/284"⟩, ⟨89, "DU/2003/873"⟩, ⟨109, "DU/2009/1240"⟩, ⟨114, "DU/2009/1240"⟩, ⟨115, "DU/2009/1240"⟩, ⟨116, "DU/2009/1240"⟩, ⟨123, "DU/2009/1240"⟩, ⟨124, "DU/2009/1240"⟩, ⟨127, "DU/2009/1240"⟩, ⟨128, "DU/2009/1240"⟩, ⟨160, "DU/2005/759"⟩, ⟨161, "DU/2015/1240"⟩, ⟨168, "DU/2003/873"⟩, ⟨173, "DU/2003/873"⟩, ⟨174, "DU/2003/873"⟩, ⟨193, "DU/1960/168"⟩, ⟨222, "DU/1960/168"⟩, ⟨231, "DU/1960/168"⟩, ⟨232, "DU/1960/168"⟩, ⟨287, "DU/2020/568"⟩, ⟨287, "DU/2004/535"⟩, ⟨299, "DU/1960/168"⟩, ⟨306, "DU/2009/1240"⟩, ⟨335, "DU/2019/730"⟩, ⟨335, "DU/2019/1063"⟩, ⟨335, "DU/2020/284"⟩, ⟨335, "DU/2004/1291"⟩, ⟨351, "DU/2006/1658"⟩, ⟨357, "DU/2020/568"⟩, ⟨357, "DU/1997/484"⟩, ⟨364, "DU/2006/1658"⟩, ⟨386, "DU/2006/1658"⟩, ⟨398, "DU/2019/1309"⟩, ⟨398, "DU/2019/1571"⟩, ⟨398, "DU/2019/1696"⟩, ⟨398, "DU/2019/1815"⟩, ⟨398, "DU/1990/95"⟩, ⟨414, "DU/2006/1658"⟩, ⟨418, "DU/2015/378"⟩, ⟨426, "DU/2019/2019"⟩, ⟨426, "DU/2020/288"⟩, ⟨434, "DU/2019/2019"⟩, ⟨484, "DU/2001/1198"⟩, ⟨485, "DU/2001/1198"⟩, ⟨491, "DU/2019/2019"⟩, ⟨495, "DU/2019/2019"⟩, ⟨497, "DU/2019/2019"⟩, ⟨545, "DU/1960/168"⟩, ⟨554, "DU/2003/1608"⟩, ⟨563, "DU/1960/168"⟩, ⟨598, "DU/1960/168"⟩, ⟨670, "DU/1960/168"⟩, ⟨672, "DU/2002/1270"⟩, ⟨699, "DU/2002/1270"⟩, ⟨706, "DU/1960/168"⟩, ⟨723, "DU/1960/168"⟩, ⟨747, "DU/2019/1590"⟩, ⟨747, "DU/2016/1579"⟩, ⟨751, "DU/2020/321"⟩, ⟨751, "DU/2020/568"⟩, ⟨751, "DU/1998/887"⟩, ⟨752, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1431"⟩, ⟨16, "DU/2019/1295"⟩, ⟨48, "DU/2019/869"⟩, ⟨88, "DU/2018/2232"⟩, ⟨89, "DU/2019/688"⟩, ⟨193, "DU/2020/256"⟩, ⟨287, "DU/2020/106"⟩, ⟨335, "DU/2018/362"⟩, ⟨357, "DU/2020/122"⟩, ⟨398, "DU/2019/506"⟩, ⟨418, "DU/2019/1167"⟩, ⟨426, "DU/2019/1843"⟩, ⟨426, "DU/2004/177"⟩, ⟨433, "DU/2004/177"⟩, ⟨484, "DU/2019/1429"⟩, ⟨490, "DU/2004/177"⟩, ⟨494, "DU/2004/177"⟩, ⟨496, "DU/2004/177"⟩, ⟨554, "DU/2019/1563"⟩, ⟨672, "DU/2019/2325"⟩, ⟨747, "DU/2019/162"⟩, ⟨751, "DU/2020/266"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1146

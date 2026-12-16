import PlLaw.Ext

/-! DU/2022/1079: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1079
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2006/1658"⟩, ⟨4, "DU/2014/1146"⟩, ⟨12, "DU/2009/1240"⟩, ⟨24, "DU/2006/1658"⟩, ⟨32, "DU/2006/1658"⟩, ⟨42, "DU/2009/1240"⟩, ⟨43, "DU/2009/1240"⟩, ⟨45, "DU/2006/1658"⟩, ⟨49, "DU/2009/1240"⟩, ⟨50, "DU/2006/1658"⟩, ⟨58, "DU/2006/1658"⟩, ⟨79, "DU/2005/759"⟩, ⟨80, "DU/2015/1240"⟩, ⟨81, "DU/2003/873"⟩, ⟨99, "DU/2009/1240"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩, ⟨107, "DU/2009/1240"⟩, ⟨116, "DU/2009/1240"⟩, ⟨117, "DU/2009/1240"⟩, ⟨120, "DU/2009/1240"⟩, ⟨121, "DU/2009/1240"⟩, ⟨162, "DU/1960/168"⟩, ⟨177, "DU/2005/759"⟩, ⟨178, "DU/2015/1240"⟩, ⟨179, "DU/2003/873"⟩, ⟨180, "DU/2003/873"⟩, ⟨181, "DU/2003/873"⟩, ⟨218, "DU/2016/1947"⟩, ⟨220, "DU/2006/1658"⟩, ⟨278, "DU/1960/168"⟩, ⟨324, "DU/2004/1291"⟩, ⟨332, "DU/2006/1658"⟩, ⟨333, "DU/2006/1658"⟩, ⟨339, "DU/1997/484"⟩, ⟨346, "DU/2006/1658"⟩, ⟨356, "DU/2006/1658"⟩, ⟨368, "DU/2006/1658"⟩, ⟨376, "DU/1998/576"⟩, ⟨379, "DU/1990/95"⟩, ⟨379, "DU/2017/730"⟩, ⟨379, "DU/1998/578"⟩, ⟨383, "DU/1990/95"⟩, ⟨385, "DU/1990/95"⟩, ⟨399, "DU/2006/1658"⟩, ⟨400, "DU/2006/1658"⟩, ⟨403, "DU/2015/378"⟩, ⟨408, "DU/1990/95"⟩, ⟨417, "DU/1990/95"⟩, ⟨420, "DU/2006/1658"⟩, ⟨421, "DU/2006/1658"⟩, ⟨426, "DU/2019/2019"⟩, ⟨435, "DU/2019/2019"⟩, ⟨493, "DU/2005/565"⟩, ⟨499, "DU/2001/1198"⟩, ⟨499, "DU/2008/1227"⟩, ⟨500, "DU/2001/1198"⟩, ⟨564, "DU/1960/168"⟩, ⟨584, "DU/1960/168"⟩, ⟨659, "DU/1960/168"⟩, ⟨662, "DU/2002/1270"⟩, ⟨692, "DU/2002/1270"⟩, ⟨733, "DU/2009/1240"⟩, ⟨737, "DU/1960/168"⟩, ⟨746, "DU/2019/1696"⟩, ⟨751, "DU/1998/887"⟩, ⟨781, "DU/1997/926"⟩, ⟨786, "DU/2014/1146"⟩, ⟨809, "DU/2014/1146"⟩, ⟨832, "DU/2024/1717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1079

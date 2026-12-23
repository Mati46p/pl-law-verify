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
  | "DU/2026/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2006/1658"⟩, ⟨4, "DU/2014/1146"⟩, ⟨12, "DU/2009/1240"⟩, ⟨24, "DU/2006/1658"⟩, ⟨32, "DU/2006/1658"⟩, ⟨42, "DU/2009/1240"⟩, ⟨43, "DU/2009/1240"⟩, ⟨45, "DU/2006/1658"⟩, ⟨49, "DU/2009/1240"⟩, ⟨50, "DU/2006/1658"⟩, ⟨58, "DU/2006/1658"⟩, ⟨79, "DU/2005/759"⟩, ⟨80, "DU/2015/1240"⟩, ⟨81, "DU/2003/873"⟩, ⟨99, "DU/2009/1240"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩, ⟨107, "DU/2009/1240"⟩, ⟨116, "DU/2009/1240"⟩, ⟨117, "DU/2009/1240"⟩, ⟨120, "DU/2009/1240"⟩, ⟨121, "DU/2009/1240"⟩, ⟨162, "DU/1960/168"⟩, ⟨177, "DU/2005/759"⟩, ⟨178, "DU/2015/1240"⟩, ⟨179, "DU/2003/873"⟩, ⟨180, "DU/2003/873"⟩, ⟨181, "DU/2003/873"⟩, ⟨217, "DU/2016/1947"⟩, ⟨219, "DU/2006/1658"⟩, ⟨277, "DU/1960/168"⟩, ⟨321, "DU/2004/1291"⟩, ⟨329, "DU/2006/1658"⟩, ⟨330, "DU/2006/1658"⟩, ⟨336, "DU/1997/484"⟩, ⟨343, "DU/2006/1658"⟩, ⟨353, "DU/2006/1658"⟩, ⟨365, "DU/2006/1658"⟩, ⟨373, "DU/1998/576"⟩, ⟨376, "DU/1990/95"⟩, ⟨376, "DU/2017/730"⟩, ⟨376, "DU/2026/912"⟩, ⟨376, "DU/1998/578"⟩, ⟨380, "DU/1990/95"⟩, ⟨382, "DU/1990/95"⟩, ⟨396, "DU/2006/1658"⟩, ⟨397, "DU/2006/1658"⟩, ⟨400, "DU/2015/378"⟩, ⟨405, "DU/1990/95"⟩, ⟨414, "DU/1990/95"⟩, ⟨417, "DU/2006/1658"⟩, ⟨418, "DU/2006/1658"⟩, ⟨423, "DU/2019/2019"⟩, ⟨432, "DU/2019/2019"⟩, ⟨490, "DU/2005/565"⟩, ⟨496, "DU/2001/1198"⟩, ⟨496, "DU/2008/1227"⟩, ⟨497, "DU/2001/1198"⟩, ⟨561, "DU/1960/168"⟩, ⟨581, "DU/1960/168"⟩, ⟨656, "DU/1960/168"⟩, ⟨659, "DU/2002/1270"⟩, ⟨686, "DU/2002/1270"⟩, ⟨728, "DU/1960/168"⟩, ⟨737, "DU/2019/1696"⟩, ⟨742, "DU/1998/887"⟩, ⟨772, "DU/1997/926"⟩, ⟨814, "DU/2014/1146"⟩, ⟨837, "DU/2014/1146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1079

import PlLaw.Ext

/-! DU/2021/234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2024/1847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2015/478"⟩, ⟨13, "DU/1997/348"⟩, ⟨16, "DU/1991/131"⟩, ⟨71, "DU/2018/9"⟩, ⟨75, "DU/2004/1291"⟩, ⟨78, "DU/1997/553"⟩, ⟨88, "DU/2017/1089"⟩, ⟨106, "DU/1997/553"⟩, ⟨135, "DU/2004/1291"⟩, ⟨138, "DU/1960/168"⟩, ⟨163, "DU/2008/1227"⟩, ⟨163, "DU/2004/1291"⟩, ⟨164, "DU/2004/1291"⟩, ⟨175, "DU/2017/1089"⟩, ⟨193, "DU/2017/1089"⟩, ⟨212, "DU/2002/558"⟩, ⟨259, "DU/2004/1291"⟩, ⟨391, "DU/2017/1089"⟩, ⟨509, "DU/1997/553"⟩, ⟨580, "DU/1964/296"⟩, ⟨582, "DU/2017/1089"⟩, ⟨626, "DU/2021/234"⟩, ⟨647, "DU/2018/646"⟩, ⟨657, "DU/1964/296"⟩, ⟨660, "DU/2004/1291"⟩, ⟨664, "DU/2017/1566"⟩, ⟨665, "DU/1994/414"⟩, ⟨666, "DU/1994/414"⟩, ⟨674, "DU/1960/168"⟩, ⟨675, "DU/2008/1227"⟩, ⟨676, "DU/2008/1227"⟩, ⟨683, "DU/1960/168"⟩, ⟨685, "DU/2002/1270"⟩, ⟨688, "DU/2008/1227"⟩, ⟨692, "DU/2008/1227"⟩, ⟨693, "DU/2008/1227"⟩, ⟨694, "DU/1960/168"⟩, ⟨697, "DU/1994/414"⟩, ⟨700, "DU/1960/168"⟩, ⟨702, "DU/2011/1368"⟩, ⟨743, "DU/1994/414"⟩, ⟨751, "DU/1966/151"⟩, ⟨880, "DU/2021/234"⟩, ⟨884, "DU/2023/1762"⟩, ⟨887, "DU/2024/1828"⟩, ⟨888, "DU/1991/131"⟩, ⟨889, "DU/1997/348"⟩, ⟨890, "DU/2024/1847"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_234

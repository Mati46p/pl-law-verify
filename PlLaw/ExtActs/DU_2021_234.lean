import PlLaw.Ext

/-! DU/2021/234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2015/478"⟩, ⟨13, "DU/1997/348"⟩, ⟨16, "DU/1991/131"⟩, ⟨83, "DU/2018/9"⟩, ⟨87, "DU/2004/1291"⟩, ⟨90, "DU/1997/553"⟩, ⟨105, "DU/2017/1089"⟩, ⟨152, "DU/2004/1291"⟩, ⟨155, "DU/1960/168"⟩, ⟨180, "DU/2008/1227"⟩, ⟨180, "DU/2004/1291"⟩, ⟨181, "DU/2004/1291"⟩, ⟨192, "DU/2017/1089"⟩, ⟨209, "DU/2017/1089"⟩, ⟨228, "DU/2002/558"⟩, ⟨369, "DU/1997/553"⟩, ⟨445, "DU/2017/1089"⟩, ⟨465, "DU/1997/938"⟩, ⟨628, "DU/1964/296"⟩, ⟨630, "DU/2017/1089"⟩, ⟨673, "DU/2021/234"⟩, ⟨696, "DU/2018/646"⟩, ⟨706, "DU/1964/296"⟩, ⟨709, "DU/2004/1291"⟩, ⟨713, "DU/2017/1566"⟩, ⟨714, "DU/1994/414"⟩, ⟨715, "DU/1994/414"⟩, ⟨722, "DU/1960/168"⟩, ⟨723, "DU/2008/1227"⟩, ⟨724, "DU/2008/1227"⟩, ⟨728, "DU/1960/168"⟩, ⟨730, "DU/2002/1270"⟩, ⟨733, "DU/2008/1227"⟩, ⟨737, "DU/2008/1227"⟩, ⟨738, "DU/2008/1227"⟩, ⟨739, "DU/1960/168"⟩, ⟨742, "DU/1994/414"⟩, ⟨745, "DU/1960/168"⟩, ⟨747, "DU/2011/1368"⟩, ⟨748, "DU/1994/414"⟩, ⟨779, "DU/1974/141"⟩, ⟨792, "DU/1994/414"⟩, ⟨800, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_234

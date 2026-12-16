import PlLaw.Ext

/-! DU/2015/1322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1995/433"⟩, ⟨6, "DU/2000/1250"⟩, ⟨9, "DU/1991/444"⟩, ⟨10, "DU/1995/433"⟩, ⟨11, "DU/1995/654"⟩, ⟨13, "DU/2009/1240"⟩, ⟨29, "DU/2000/1250"⟩, ⟨33, "DU/2000/1250"⟩, ⟨44, "DU/2019/1214"⟩, ⟨46, "DU/1991/444"⟩, ⟨50, "DU/2006/1658"⟩, ⟨50, "DU/2014/1146"⟩, ⟨50, "DU/2022/1079"⟩, ⟨58, "DU/2003/873"⟩, ⟨58, "DU/2018/1668"⟩, ⟨58, "DU/2018/646"⟩, ⟨69, "DU/1996/561"⟩, ⟨69, "DU/1981/122"⟩, ⟨74, "DU/2006/1658"⟩, ⟨74, "DU/2022/1079"⟩, ⟨93, "DU/1974/141"⟩, ⟨123, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨127, "DU/1974/141"⟩, ⟨130, "DU/1995/433"⟩, ⟨132, "DU/1995/433"⟩, ⟨133, "DU/1995/433"⟩, ⟨134, "DU/1960/168"⟩, ⟨136, "DU/2000/306"⟩, ⟨149, "DU/2000/306"⟩, ⟨176, "DU/1964/93"⟩, ⟨180, "DU/1964/93"⟩, ⟨188, "DU/1964/93"⟩, ⟨209, "DU/1995/433"⟩, ⟨210, "DU/2004/1203"⟩, ⟨211, "DU/1995/433"⟩, ⟨216, "DU/1995/433"⟩, ⟨245, "DU/2022/655"⟩, ⟨254, "DU/2009/1240"⟩, ⟨255, "DU/1991/400"⟩, ⟨256, "DU/2009/1240"⟩, ⟨257, "DU/2024/1907"⟩, ⟨258, "DU/2009/1240"⟩, ⟨261, "DU/2024/1907"⟩, ⟨300, "DU/1995/433"⟩, ⟨311, "DU/2019/2019"⟩, ⟨322, "DU/1964/296"⟩, ⟨322, "DU/1966/151"⟩, ⟨323, "DU/1964/296"⟩, ⟨343, "DU/1966/151"⟩, ⟨346, "DU/1964/93"⟩, ⟨355, "DU/2000/1250"⟩, ⟨363, "DU/1991/444"⟩, ⟨400, "DU/1964/93"⟩, ⟨448, "DU/1994/600"⟩, ⟨451, "DU/1997/741"⟩, ⟨454, "DU/1981/122"⟩, ⟨460, "DU/2000/1250"⟩, ⟨476, "DU/1997/741"⟩, ⟨487, "DU/2016/2259"⟩, ⟨501, "DU/1995/654"⟩, ⟨502, "DU/1995/654"⟩, ⟨508, "DU/2019/2019"⟩, ⟨510, "DU/2016/1202"⟩, ⟨520, "DU/1995/654"⟩, ⟨542, "DU/1995/433"⟩, ⟨558, "DU/1995/433"⟩, ⟨580, "DU/1995/433"⟩, ⟨609, "DU/1995/433"⟩, ⟨636, "DU/1995/433"⟩, ⟨640, "DU/1997/741"⟩, ⟨640, "DU/1964/93"⟩, ⟨645, "DU/1995/433"⟩, ⟨649, "DU/1990/462"⟩, ⟨649, "DU/2018/138"⟩, ⟨653, "DU/1994/388"⟩, ⟨694, "DU/2000/1250"⟩, ⟨714, "DU/2016/2259"⟩, ⟨717, "DU/1997/741"⟩, ⟨749, "DU/1995/433"⟩, ⟨756, "DU/1974/141"⟩, ⟨762, "DU/1994/591"⟩, ⟨801, "DU/2009/1240"⟩, ⟨804, "DU/2025/603"⟩, ⟨811, "DU/2024/1907"⟩, ⟨818, "DU/1995/433"⟩, ⟨819, "DU/2000/306"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨750, "DU/1996/405"⟩, ⟨763, "DU/1996/405"⟩, ⟨764, "DU/1996/405"⟩, ⟨765, "DU/1996/405"⟩, ⟨773, "DU/1996/405"⟩, ⟨802, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1322

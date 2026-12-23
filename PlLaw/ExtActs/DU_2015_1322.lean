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
def okRefs : List ExtRef := [⟨8, "DU/1995/433"⟩, ⟨9, "DU/2000/1250"⟩, ⟨12, "DU/1991/444"⟩, ⟨13, "DU/1995/433"⟩, ⟨14, "DU/1995/654"⟩, ⟨16, "DU/2009/1240"⟩, ⟨33, "DU/2000/1250"⟩, ⟨37, "DU/2000/1250"⟩, ⟨48, "DU/2019/1214"⟩, ⟨50, "DU/1991/444"⟩, ⟨51, "DU/2000/1250"⟩, ⟨55, "DU/2006/1658"⟩, ⟨55, "DU/2014/1146"⟩, ⟨55, "DU/2022/1079"⟩, ⟨63, "DU/2003/873"⟩, ⟨63, "DU/2018/1668"⟩, ⟨63, "DU/2018/646"⟩, ⟨74, "DU/1996/561"⟩, ⟨74, "DU/1981/122"⟩, ⟨78, "DU/2000/1250"⟩, ⟨79, "DU/2006/1658"⟩, ⟨79, "DU/2022/1079"⟩, ⟨98, "DU/1974/141"⟩, ⟨128, "DU/1974/141"⟩, ⟨129, "DU/1974/141"⟩, ⟨132, "DU/1974/141"⟩, ⟨135, "DU/1995/433"⟩, ⟨137, "DU/1995/433"⟩, ⟨138, "DU/1995/433"⟩, ⟨139, "DU/1960/168"⟩, ⟨141, "DU/2000/306"⟩, ⟨154, "DU/2000/306"⟩, ⟨181, "DU/1964/93"⟩, ⟨185, "DU/1964/93"⟩, ⟨193, "DU/1964/93"⟩, ⟨201, "DU/1994/591"⟩, ⟨213, "DU/1995/433"⟩, ⟨214, "DU/1995/433"⟩, ⟨215, "DU/2004/1203"⟩, ⟨216, "DU/1995/433"⟩, ⟨221, "DU/1995/433"⟩, ⟨250, "DU/2022/655"⟩, ⟨260, "DU/2009/1240"⟩, ⟨261, "DU/1991/400"⟩, ⟨262, "DU/2009/1240"⟩, ⟨263, "DU/2024/1907"⟩, ⟨264, "DU/2009/1240"⟩, ⟨267, "DU/2024/1907"⟩, ⟨305, "DU/1995/433"⟩, ⟨316, "DU/2019/2019"⟩, ⟨326, "DU/1964/296"⟩, ⟨326, "DU/1966/151"⟩, ⟨327, "DU/1964/296"⟩, ⟨347, "DU/1966/151"⟩, ⟨350, "DU/1964/93"⟩, ⟨358, "DU/2000/1250"⟩, ⟨366, "DU/1991/444"⟩, ⟨388, "DU/2000/1250"⟩, ⟨403, "DU/1964/93"⟩, ⟨448, "DU/1994/600"⟩, ⟨451, "DU/1997/741"⟩, ⟨454, "DU/1981/122"⟩, ⟨457, "DU/2000/1250"⟩, ⟨459, "DU/2000/1250"⟩, ⟨471, "DU/1997/741"⟩, ⟨482, "DU/2016/2259"⟩, ⟨494, "DU/1995/654"⟩, ⟨495, "DU/1995/654"⟩, ⟨501, "DU/2019/2019"⟩, ⟨503, "DU/2016/1202"⟩, ⟨513, "DU/1995/654"⟩, ⟨535, "DU/1995/433"⟩, ⟨551, "DU/1995/433"⟩, ⟨573, "DU/1995/433"⟩, ⟨602, "DU/1995/433"⟩, ⟨607, "DU/1997/741"⟩, ⟨627, "DU/1995/433"⟩, ⟨631, "DU/1997/741"⟩, ⟨631, "DU/1964/93"⟩, ⟨636, "DU/1995/433"⟩, ⟨639, "DU/1990/462"⟩, ⟨639, "DU/2018/138"⟩, ⟨643, "DU/1994/388"⟩, ⟨682, "DU/2000/1250"⟩, ⟨701, "DU/2016/2259"⟩, ⟨704, "DU/1997/741"⟩, ⟨754, "DU/1995/433"⟩, ⟨761, "DU/1974/141"⟩, ⟨767, "DU/1994/591"⟩, ⟨806, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨755, "DU/1996/405"⟩, ⟨768, "DU/1996/405"⟩, ⟨769, "DU/1996/405"⟩, ⟨770, "DU/1996/405"⟩, ⟨778, "DU/1996/405"⟩, ⟨807, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1322

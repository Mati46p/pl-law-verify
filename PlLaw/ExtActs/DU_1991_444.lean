import PlLaw.Ext

/-! DU/1991/444: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_444
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/494" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1973/283" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨64, "DU/2019/2019"⟩, ⟨85, "DU/1964/93"⟩, ⟨104, "DU/2008/1227"⟩, ⟨105, "DU/2008/1227"⟩, ⟨106, "DU/2008/1227"⟩, ⟨147, "DU/2005/1399"⟩, ⟨180, "DU/2018/649"⟩, ⟨199, "DU/1996/561"⟩, ⟨258, "DU/2018/1668"⟩, ⟨283, "DU/1997/724"⟩, ⟨285, "DU/2024/1907"⟩, ⟨340, "DU/2021/1718"⟩, ⟨408, "DU/2004/880"⟩, ⟨437, "DU/1964/93"⟩, ⟨438, "DU/1964/93"⟩, ⟨456, "DU/2009/340"⟩, ⟨457, "DU/2010/963"⟩, ⟨476, "DU/1964/93"⟩, ⟨478, "DU/2010/675"⟩, ⟨484, "DU/2010/675"⟩, ⟨488, "DU/2010/675"⟩, ⟨490, "DU/2010/675"⟩, ⟨491, "DU/2010/675"⟩, ⟨494, "DU/2010/675"⟩, ⟨495, "DU/2010/675"⟩, ⟨521, "DU/2003/873"⟩, ⟨584, "DU/2019/125"⟩, ⟨585, "DU/2013/628"⟩, ⟨588, "DU/2013/628"⟩, ⟨589, "DU/2013/628"⟩, ⟨618, "DU/1994/591"⟩, ⟨665, "DU/1995/713"⟩, ⟨673, "DU/1995/713"⟩, ⟨680, "DU/2025/1795"⟩, ⟨685, "DU/2018/2161"⟩, ⟨712, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨729, "DU/1949/494"⟩, ⟨734, "DU/1949/494"⟩, ⟨744, "DU/1949/494"⟩, ⟨745, "DU/1973/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_444

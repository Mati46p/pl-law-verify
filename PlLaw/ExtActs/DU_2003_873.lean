import PlLaw.Ext

/-! DU/2003/873: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_873
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2024/1761" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2009/1240"⟩, ⟨16, "DU/2017/1909"⟩, ⟨17, "DU/2017/1909"⟩, ⟨21, "DU/2009/1240"⟩, ⟨28, "DU/2010/857"⟩, ⟨52, "DU/2011/654"⟩, ⟨77, "DU/2011/1203"⟩, ⟨83, "DU/2022/1812"⟩, ⟨90, "DU/2001/1198"⟩, ⟨92, "DU/2001/1198"⟩, ⟨93, "DU/2001/1198"⟩, ⟨97, "DU/2009/1240"⟩, ⟨109, "DU/2006/1658"⟩, ⟨109, "DU/2014/1146"⟩, ⟨109, "DU/2022/1079"⟩, ⟨111, "DU/2009/1240"⟩, ⟨146, "DU/2018/646"⟩, ⟨152, "DU/1997/776"⟩, ⟨153, "DU/2003/1143"⟩, ⟨153, "DU/2006/651"⟩, ⟨157, "DU/2018/646"⟩, ⟨161, "DU/1997/769"⟩, ⟨175, "DU/2018/646"⟩, ⟨204, "DU/2019/2019"⟩, ⟨205, "DU/2002/558"⟩, ⟨205, "DU/2009/1240"⟩, ⟨207, "DU/2009/1240"⟩, ⟨210, "DU/2011/1241"⟩, ⟨210, "DU/2011/1240"⟩, ⟨210, "DU/1991/351"⟩, ⟨210, "DU/2009/1240"⟩, ⟨276, "DU/1960/168"⟩, ⟨287, "DU/2009/1240"⟩, ⟨361, "DU/1960/168"⟩, ⟨369, "DU/1964/93"⟩, ⟨393, "DU/1997/769"⟩, ⟨402, "DU/1997/926"⟩, ⟨481, "DU/1997/926"⟩, ⟨501, "DU/1995/702"⟩, ⟨508, "DU/1997/926"⟩, ⟨518, "DU/2009/1240"⟩, ⟨570, "DU/1992/86"⟩, ⟨572, "DU/2017/59"⟩, ⟨573, "DU/2011/654"⟩, ⟨574, "DU/1966/151"⟩, ⟨581, "DU/1960/168"⟩, ⟨592, "DU/1996/492"⟩, ⟨634, "DU/2014/1146"⟩, ⟨634, "DU/2022/1079"⟩, ⟨634, "DU/2001/627"⟩, ⟨660, "DU/1974/141"⟩, ⟨687, "DU/1990/95"⟩, ⟨687, "DU/1998/578"⟩, ⟨687, "DU/1998/576"⟩, ⟨688, "DU/2018/1668"⟩, ⟨708, "DU/1998/576"⟩, ⟨715, "DU/2014/1146"⟩, ⟨715, "DU/2022/1079"⟩, ⟨735, "DU/1974/141"⟩, ⟨742, "DU/1990/95"⟩, ⟨768, "DU/2009/206"⟩, ⟨787, "DU/1964/93"⟩, ⟨800, "DU/2004/2135"⟩, ⟨801, "DU/2004/2135"⟩, ⟨808, "DU/1964/93"⟩, ⟨817, "DU/2001/1148"⟩, ⟨824, "DU/2024/1761"⟩, ⟨837, "DU/2024/1940"⟩, ⟨840, "DU/2003/874"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_873

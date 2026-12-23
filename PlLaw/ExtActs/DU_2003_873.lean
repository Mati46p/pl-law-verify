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
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2009/1240"⟩, ⟨16, "DU/2017/1909"⟩, ⟨17, "DU/2017/1909"⟩, ⟨21, "DU/2009/1240"⟩, ⟨27, "DU/2010/857"⟩, ⟨51, "DU/2011/654"⟩, ⟨76, "DU/2011/1203"⟩, ⟨82, "DU/2022/1812"⟩, ⟨88, "DU/2001/1198"⟩, ⟨90, "DU/2001/1198"⟩, ⟨91, "DU/2001/1198"⟩, ⟨95, "DU/2009/1240"⟩, ⟨107, "DU/2006/1658"⟩, ⟨107, "DU/2014/1146"⟩, ⟨107, "DU/2022/1079"⟩, ⟨109, "DU/2009/1240"⟩, ⟨113, "DU/2009/1240"⟩, ⟨154, "DU/1960/168"⟩, ⟨179, "DU/2002/1679"⟩, ⟨187, "DU/2018/646"⟩, ⟨193, "DU/1997/776"⟩, ⟨194, "DU/2003/1143"⟩, ⟨194, "DU/2006/651"⟩, ⟨198, "DU/2018/646"⟩, ⟨202, "DU/1997/769"⟩, ⟨215, "DU/2018/646"⟩, ⟨246, "DU/2019/2019"⟩, ⟨247, "DU/2002/558"⟩, ⟨247, "DU/2009/1240"⟩, ⟨249, "DU/2009/1240"⟩, ⟨252, "DU/2011/1241"⟩, ⟨252, "DU/2011/1240"⟩, ⟨252, "DU/1991/351"⟩, ⟨252, "DU/2009/1240"⟩, ⟨320, "DU/1960/168"⟩, ⟨331, "DU/2009/1240"⟩, ⟨402, "DU/1960/168"⟩, ⟨410, "DU/1964/93"⟩, ⟨434, "DU/1997/769"⟩, ⟨443, "DU/1997/926"⟩, ⟨521, "DU/1997/926"⟩, ⟨541, "DU/1995/702"⟩, ⟨548, "DU/1997/926"⟩, ⟨558, "DU/2009/1240"⟩, ⟨622, "DU/1992/86"⟩, ⟨624, "DU/2017/59"⟩, ⟨625, "DU/2011/654"⟩, ⟨626, "DU/1966/151"⟩, ⟨633, "DU/1960/168"⟩, ⟨644, "DU/1996/492"⟩, ⟨686, "DU/2014/1146"⟩, ⟨686, "DU/2022/1079"⟩, ⟨687, "DU/2001/627"⟩, ⟨714, "DU/1974/141"⟩, ⟨741, "DU/1990/95"⟩, ⟨741, "DU/1998/578"⟩, ⟨741, "DU/1998/576"⟩, ⟨742, "DU/2018/1668"⟩, ⟨762, "DU/1998/576"⟩, ⟨769, "DU/2014/1146"⟩, ⟨769, "DU/2022/1079"⟩, ⟨789, "DU/1974/141"⟩, ⟨796, "DU/1990/95"⟩, ⟨822, "DU/2009/206"⟩, ⟨840, "DU/1964/93"⟩, ⟨853, "DU/2004/2135"⟩, ⟨854, "DU/2004/2135"⟩, ⟨861, "DU/1964/93"⟩, ⟨870, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_873

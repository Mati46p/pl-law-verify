import PlLaw.Ext

/-! DU/2023/1597: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1597
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/474" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2017/990" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/717"⟩, ⟨4, "DU/1994/414"⟩, ⟨5, "DU/1997/348"⟩, ⟨9, "DU/2015/478"⟩, ⟨10, "DU/2013/21"⟩, ⟨11, "DU/2001/627"⟩, ⟨13, "DU/2015/478"⟩, ⟨14, "DU/2015/478"⟩, ⟨15, "DU/1984/268"⟩, ⟨15, "DU/1995/78"⟩, ⟨20, "DU/2000/983"⟩, ⟨21, "DU/2001/44"⟩, ⟨22, "DU/2022/24"⟩, ⟨23, "DU/2015/478"⟩, ⟨23, "DU/2018/2073"⟩, ⟨24, "DU/2018/1668"⟩, ⟨25, "DU/2015/478"⟩, ⟨27, "DU/2001/627"⟩, ⟨43, "DU/2003/592"⟩, ⟨55, "DU/2003/717"⟩, ⟨58, "DU/1995/78"⟩, ⟨75, "DU/2015/478"⟩, ⟨79, "DU/2015/478"⟩, ⟨90, "DU/1997/44"⟩, ⟨91, "DU/2003/721"⟩, ⟨92, "DU/2003/789"⟩, ⟨93, "DU/2009/340"⟩, ⟨94, "DU/2009/700"⟩, ⟨95, "DU/2010/675"⟩, ⟨96, "DU/2010/963"⟩, ⟨97, "DU/2011/789"⟩, ⟨98, "DU/2015/1265"⟩, ⟨99, "DU/2017/820"⟩, ⟨100, "DU/2017/990"⟩, ⟨101, "DU/2018/1089"⟩, ⟨102, "DU/2019/630"⟩, ⟨138, "DU/2008/1227"⟩, ⟨142, "DU/2002/1204"⟩, ⟨144, "DU/2003/717"⟩, ⟨145, "DU/2005/1399"⟩, ⟨147, "DU/1995/78"⟩, ⟨151, "DU/2003/789"⟩, ⟨152, "DU/2003/789"⟩, ⟨154, "DU/2003/717"⟩, ⟨155, "DU/2002/1112"⟩, ⟨157, "DU/2001/627"⟩, ⟨158, "DU/1991/131"⟩, ⟨164, "DU/2003/717"⟩, ⟨165, "DU/1989/163"⟩, ⟨165, "DU/2003/717"⟩, ⟨169, "DU/2003/1568"⟩, ⟨169, "DU/2010/474"⟩, ⟨199, "DU/1994/414"⟩, ⟨201, "DU/2023/1597"⟩, ⟨217, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1597

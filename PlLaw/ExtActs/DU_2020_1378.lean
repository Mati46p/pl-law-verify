import PlLaw.Ext

/-! DU/2020/1378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1295" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1554" => .uchylony
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1580" => .uchylony
  | "DU/2019/1815" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2169" => .uchylony
  | "DU/2019/2410" => .uchylony
  | "DU/2019/2475" => .uchylony
  | "DU/2019/512" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/1043" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/234" => .uchylony
  | "DU/2020/282" => .uchylony
  | "DU/2020/283" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/293" => .uchylony
  | "DU/2020/310" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/400" => .obowiazujacy
  | "DU/2020/462" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/55" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/713" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/833" => .uchylony
  | "DU/2020/843" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/910" => .uchylony
  | "DU/2020/981" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2006/1658"⟩, ⟨94, "DU/1990/95"⟩, ⟨95, "DU/2020/284"⟩, ⟨95, "DU/1991/131"⟩, ⟨102, "DU/2020/843"⟩, ⟨102, "DU/2020/1086"⟩, ⟨102, "DU/1997/348"⟩, ⟨103, "DU/2019/1571"⟩, ⟨103, "DU/2019/1815"⟩, ⟨103, "DU/1998/576"⟩, ⟨114, "DU/2001/627"⟩, ⟨117, "DU/2019/1495"⟩, ⟨117, "DU/2020/284"⟩, ⟨117, "DU/2002/1112"⟩, ⟨123, "DU/2020/471"⟩, ⟨123, "DU/2020/782"⟩, ⟨123, "DU/2020/1086"⟩, ⟨123, "DU/2003/717"⟩, ⟨155, "DU/2003/789"⟩, ⟨156, "DU/2020/782"⟩, ⟨156, "DU/2003/1568"⟩, ⟨163, "DU/2020/471"⟩, ⟨163, "DU/2004/880"⟩, ⟨164, "DU/2020/284"⟩, ⟨164, "DU/2020/322"⟩, ⟨164, "DU/2020/471"⟩, ⟨164, "DU/2008/1227"⟩, ⟨167, "DU/2019/1724"⟩, ⟨167, "DU/2019/2020"⟩, ⟨167, "DU/2020/284"⟩, ⟨167, "DU/2020/1086"⟩, ⟨167, "DU/2009/700"⟩, ⟨168, "DU/2020/471"⟩, ⟨168, "DU/2020/875"⟩, ⟨168, "DU/2010/675"⟩, ⟨169, "DU/2019/2493"⟩, ⟨169, "DU/2020/400"⟩, ⟨169, "DU/2020/462"⟩, ⟨169, "DU/2020/875"⟩, ⟨169, "DU/2011/13"⟩, ⟨170, "DU/2016/961"⟩, ⟨171, "DU/2017/59"⟩, ⟨172, "DU/2017/730"⟩, ⟨177, "DU/2020/284"⟩, ⟨177, "DU/2020/695"⟩, ⟨177, "DU/2020/782"⟩, ⟨177, "DU/2020/875"⟩, ⟨177, "DU/2017/1566"⟩, ⟨182, "DU/2018/1089"⟩, ⟨187, "DU/2019/630"⟩, ⟨187, "DU/2020/284"⟩, ⟨187, "DU/2020/471"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1295"⟩, ⟨94, "DU/2020/713"⟩, ⟨95, "DU/2019/2169"⟩, ⟨102, "DU/2020/833"⟩, ⟨103, "DU/2019/512"⟩, ⟨114, "DU/2020/1219"⟩, ⟨117, "DU/2019/1580"⟩, ⟨123, "DU/2020/293"⟩, ⟨155, "DU/2020/1043"⟩, ⟨156, "DU/2020/282"⟩, ⟨163, "DU/2020/55"⟩, ⟨164, "DU/2020/283"⟩, ⟨167, "DU/2019/1554"⟩, ⟨168, "DU/2019/2410"⟩, ⟨169, "DU/2019/2475"⟩, ⟨170, "DU/2020/981"⟩, ⟨171, "DU/2020/910"⟩, ⟨177, "DU/2020/310"⟩, ⟨182, "DU/2020/234"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1378

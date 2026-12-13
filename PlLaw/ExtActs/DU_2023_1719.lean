import PlLaw.Ext

/-! DU/2023/1719: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1719
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/167" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2020/2187" => .obowiazujacy
  | "DU/2021/1073" => .obowiazujacy
  | "DU/2022/2409" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2023/1003" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/215" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/40" => .uchylony
  | "DU/2023/57" => .uchylony
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/602" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/702" => .uchylony
  | "DU/2023/756" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/824" => .uchylony
  | "DU/2023/877" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2001/627"⟩, ⟨9, "DU/2022/2687"⟩, ⟨9, "DU/2023/877"⟩, ⟨9, "DU/2023/1506"⟩, ⟨9, "DU/2023/1688"⟩, ⟨9, "DU/2001/627"⟩, ⟨10, "DU/2001/627"⟩, ⟨11, "DU/2001/627"⟩, ⟨12, "DU/2023/1688"⟩, ⟨12, "DU/2017/1566"⟩, ⟨13, "DU/2017/1566"⟩, ⟨14, "DU/2017/1566"⟩, ⟨15, "DU/2023/1597"⟩, ⟨15, "DU/2023/1688"⟩, ⟨15, "DU/2013/21"⟩, ⟨15, "DU/2001/627"⟩, ⟨16, "DU/2023/1597"⟩, ⟨16, "DU/2023/1688"⟩, ⟨16, "DU/1995/78"⟩, ⟨17, "DU/2001/627"⟩, ⟨18, "DU/2013/21"⟩, ⟨19, "DU/2001/627"⟩, ⟨20, "DU/2001/627"⟩, ⟨22, "DU/2001/627"⟩, ⟨23, "DU/2017/1566"⟩, ⟨28, "DU/2001/627"⟩, ⟨35, "DU/2020/2187"⟩, ⟨35, "DU/2001/627"⟩, ⟨38, "DU/2023/1195"⟩, ⟨38, "DU/1991/335"⟩, ⟨39, "DU/2023/1123"⟩, ⟨39, "DU/2023/1234"⟩, ⟨39, "DU/2023/1703"⟩, ⟨39, "DU/2005/565"⟩, ⟨50, "DU/2013/21"⟩, ⟨57, "DU/2001/627"⟩, ⟨59, "DU/2017/1566"⟩, ⟨71, "DU/2023/1030"⟩, ⟨71, "DU/2023/1532"⟩, ⟨71, "DU/2010/1228"⟩, ⟨79, "DU/2023/572"⟩, ⟨79, "DU/2023/1463"⟩, ⟨79, "DU/2023/1688"⟩, ⟨79, "DU/1990/95"⟩, ⟨84, "DU/2001/627"⟩, ⟨85, "DU/2017/1566"⟩, ⟨88, "DU/2023/215"⟩, ⟨88, "DU/2002/1360"⟩, ⟨95, "DU/1966/151"⟩, ⟨96, "DU/2023/1615"⟩, ⟨96, "DU/1964/93"⟩, ⟨118, "DU/2001/627"⟩, ⟨118, "DU/2002/1360"⟩, ⟨119, "DU/2001/627"⟩, ⟨120, "DU/2001/627"⟩, ⟨124, "DU/2002/1360"⟩, ⟨141, "DU/2023/967"⟩, ⟨141, "DU/2023/1003"⟩, ⟨141, "DU/2003/789"⟩, ⟨141, "DU/2001/627"⟩, ⟨142, "DU/2023/1113"⟩, ⟨142, "DU/2023/1463"⟩, ⟨142, "DU/2023/1506"⟩, ⟨142, "DU/2023/1688"⟩, ⟨142, "DU/2003/789"⟩, ⟨142, "DU/1997/741"⟩, ⟨148, "DU/2023/803"⟩, ⟨148, "DU/1960/168"⟩, ⟨164, "DU/2013/21"⟩, ⟨165, "DU/2013/21"⟩, ⟨166, "DU/2013/21"⟩, ⟨167, "DU/2013/21"⟩, ⟨168, "DU/2001/627"⟩, ⟨169, "DU/2001/627"⟩, ⟨170, "DU/2007/493"⟩, ⟨171, "DU/1995/78"⟩, ⟨172, "DU/2023/1113"⟩, ⟨172, "DU/2023/1501"⟩, ⟨172, "DU/2023/1506"⟩, ⟨172, "DU/2023/1688"⟩, ⟨172, "DU/2008/1227"⟩, ⟨175, "DU/2013/21"⟩, ⟨176, "DU/2013/21"⟩, ⟨177, "DU/2001/627"⟩, ⟨178, "DU/2007/493"⟩, ⟨179, "DU/1995/78"⟩, ⟨181, "DU/2007/493"⟩, ⟨185, "DU/2005/565"⟩, ⟨201, "DU/2007/493"⟩, ⟨202, "DU/2002/1360"⟩, ⟨206, "DU/2017/1566"⟩, ⟨208, "DU/2001/627"⟩, ⟨221, "DU/1997/741"⟩, ⟨227, "DU/2001/627"⟩, ⟨232, "DU/2003/789"⟩, ⟨243, "DU/1997/741"⟩, ⟨259, "DU/1997/741"⟩, ⟨265, "DU/2021/1073"⟩, ⟨265, "DU/2014/40"⟩, ⟨276, "DU/2003/789"⟩, ⟨277, "DU/1997/741"⟩, ⟨278, "DU/1964/93"⟩, ⟨283, "DU/1997/741"⟩, ⟨292, "DU/2004/1291"⟩, ⟨294, "DU/1966/151"⟩, ⟨306, "DU/2013/21"⟩, ⟨307, "DU/2013/21"⟩, ⟨308, "DU/2013/21"⟩, ⟨309, "DU/2013/21"⟩, ⟨310, "DU/2013/21"⟩, ⟨311, "DU/2001/627"⟩, ⟨312, "DU/2001/627"⟩, ⟨313, "DU/2007/493"⟩, ⟨314, "DU/1995/78"⟩, ⟨315, "DU/2008/1227"⟩, ⟨316, "DU/2007/493"⟩, ⟨317, "DU/2007/493"⟩, ⟨318, "DU/2007/493"⟩, ⟨319, "DU/2007/493"⟩, ⟨320, "DU/2007/493"⟩, ⟨323, "DU/1994/414"⟩, ⟨324, "DU/1994/414"⟩, ⟨325, "DU/2023/1688"⟩, ⟨325, "DU/1995/78"⟩, ⟨327, "DU/1995/78"⟩, ⟨328, "DU/2001/627"⟩, ⟨329, "DU/2001/627"⟩, ⟨330, "DU/2001/627"⟩, ⟨331, "DU/2013/21"⟩, ⟨339, "DU/1994/414"⟩, ⟨347, "DU/1997/926"⟩, ⟨354, "DU/2017/1566"⟩, ⟨356, "DU/2001/627"⟩, ⟨368, "DU/2007/493"⟩, ⟨388, "DU/1997/926"⟩, ⟨403, "DU/1997/926"⟩, ⟨404, "DU/2023/1195"⟩, ⟨404, "DU/1991/335"⟩, ⟨405, "DU/2022/2687"⟩, ⟨405, "DU/2023/877"⟩, ⟨405, "DU/2023/1506"⟩, ⟨405, "DU/2023/1688"⟩, ⟨405, "DU/2001/627"⟩, ⟨411, "DU/2023/1113"⟩, ⟨411, "DU/2023/1501"⟩, ⟨411, "DU/2023/1506"⟩, ⟨411, "DU/2023/1688"⟩, ⟨411, "DU/2008/1227"⟩, ⟨418, "DU/2007/493"⟩, ⟨420, "DU/2007/493"⟩, ⟨421, "DU/2007/493"⟩, ⟨435, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2022/2556"⟩, ⟨12, "DU/2023/1478"⟩, ⟨15, "DU/2023/1587"⟩, ⟨16, "DU/2022/2409"⟩, ⟨38, "DU/2023/824"⟩, ⟨39, "DU/2023/57"⟩, ⟨71, "DU/2023/756"⟩, ⟨79, "DU/2023/40"⟩, ⟨95, "DU/2022/479"⟩, ⟨96, "DU/2023/1610"⟩, ⟨141, "DU/2023/602"⟩, ⟨142, "DU/2023/344"⟩, ⟨148, "DU/2023/775"⟩, ⟨172, "DU/2023/1094"⟩, ⟨173, "DU/1959/167"⟩, ⟨173, "DU/1994/196"⟩, ⟨173, "DU/1997/592"⟩, ⟨173, "DU/1980/6"⟩, ⟨292, "DU/2023/702"⟩, ⟨323, "DU/2023/682"⟩, ⟨325, "DU/2023/1356"⟩, ⟨347, "DU/2022/2651"⟩, ⟨404, "DU/2023/824"⟩, ⟨405, "DU/2022/2556"⟩, ⟨411, "DU/2023/1094"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1719

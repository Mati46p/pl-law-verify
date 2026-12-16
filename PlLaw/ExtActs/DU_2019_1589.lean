import PlLaw.Ext

/-! DU/2019/1589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1280" => .uchylony
  | "DU/2021/485" => .uchylony
  | "DU/2022/2409" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1786" => .uchylony
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/1589"⟩, ⟨1, "DU/2023/1688"⟩, ⟨17, "DU/2023/1615"⟩, ⟨17, "DU/2023/1688"⟩, ⟨17, "DU/2023/1762"⟩, ⟨17, "DU/1989/163"⟩, ⟨19, "DU/2023/1720"⟩, ⟨19, "DU/2019/2019"⟩, ⟨20, "DU/1997/741"⟩, ⟨22, "DU/1997/741"⟩, ⟨32, "DU/2008/1227"⟩, ⟨33, "DU/2023/951"⟩, ⟨33, "DU/2023/1688"⟩, ⟨33, "DU/2023/1904"⟩, ⟨33, "DU/2003/1568"⟩, ⟨46, "DU/1994/414"⟩, ⟨49, "DU/1997/741"⟩, ⟨56, "DU/2023/1597"⟩, ⟨56, "DU/2023/1688"⟩, ⟨56, "DU/2023/1890"⟩, ⟨56, "DU/2023/1963"⟩, ⟨56, "DU/2023/2029"⟩, ⟨56, "DU/1995/78"⟩, ⟨56, "DU/2017/1566"⟩, ⟨59, "DU/2023/760"⟩, ⟨59, "DU/2023/1193"⟩, ⟨59, "DU/2023/1688"⟩, ⟨59, "DU/1985/60"⟩, ⟨60, "DU/2023/1720"⟩, ⟨60, "DU/2023/2029"⟩, ⟨60, "DU/2003/789"⟩, ⟨62, "DU/2023/1796"⟩, ⟨62, "DU/1997/44"⟩, ⟨63, "DU/2023/1688"⟩, ⟨63, "DU/2023/2029"⟩, ⟨63, "DU/1991/131"⟩, ⟨65, "DU/1989/163"⟩, ⟨83, "DU/2003/717"⟩, ⟨91, "DU/2023/803"⟩, ⟨91, "DU/1960/168"⟩, ⟨92, "DU/1994/414"⟩, ⟨93, "DU/2023/28"⟩, ⟨93, "DU/2023/1688"⟩, ⟨93, "DU/2015/1777"⟩, ⟨116, "DU/1997/741"⟩, ⟨126, "DU/1960/168"⟩, ⟨128, "DU/2008/1227"⟩, ⟨129, "DU/2008/1227"⟩, ⟨131, "DU/2003/717"⟩, ⟨141, "DU/2023/1688"⟩, ⟨141, "DU/2023/1890"⟩, ⟨141, "DU/2004/880"⟩, ⟨151, "DU/2017/1566"⟩, ⟨152, "DU/2017/1566"⟩, ⟨158, "DU/2008/1227"⟩, ⟨174, "DU/1997/44"⟩, ⟨175, "DU/1997/741"⟩, ⟨193, "DU/1997/741"⟩, ⟨196, "DU/2017/1566"⟩, ⟨198, "DU/1995/78"⟩, ⟨200, "DU/1997/741"⟩, ⟨207, "DU/1960/168"⟩, ⟨209, "DU/1960/168"⟩, ⟨211, "DU/2023/1705"⟩, ⟨211, "DU/2023/1860"⟩, ⟨211, "DU/2002/1270"⟩, ⟨215, "DU/1960/168"⟩, ⟨216, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1280"⟩, ⟨17, "DU/2023/1752"⟩, ⟨19, "DU/2023/1605"⟩, ⟨20, "DU/2023/344"⟩, ⟨32, "DU/2023/1094"⟩, ⟨33, "DU/2022/840"⟩, ⟨46, "DU/2023/682"⟩, ⟨56, "DU/2022/2409"⟩, ⟨56, "DU/2023/1478"⟩, ⟨59, "DU/2023/645"⟩, ⟨60, "DU/2023/1786"⟩, ⟨63, "DU/2023/960"⟩, ⟨65, "DU/2023/977"⟩, ⟨91, "DU/2023/775"⟩, ⟨93, "DU/2021/485"⟩, ⟨141, "DU/2023/1336"⟩, ⟨211, "DU/2023/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1589

import PlLaw.Ext

/-! DU/1994/591: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_591
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/146" => .uchylony
  | "DU/1985/142" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2024/619" => .obowiazujacy
  | "DU/2025/1218" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2018/1629"⟩, ⟨4, "DU/2018/1629"⟩, ⟨11, "DU/2018/649"⟩, ⟨13, "DU/2018/1629"⟩, ⟨13, "DU/2018/647"⟩, ⟨17, "DU/2003/873"⟩, ⟨18, "DU/2018/2212"⟩, ⟨48, "DU/2018/1629"⟩, ⟨48, "DU/1995/702"⟩, ⟨228, "DU/2018/649"⟩, ⟨559, "DU/2000/1037"⟩, ⟨588, "DU/2024/1685"⟩, ⟨697, "DU/2024/1685"⟩, ⟨732, "DU/2003/873"⟩, ⟨733, "DU/2003/873"⟩, ⟨745, "DU/2003/873"⟩, ⟨746, "DU/2003/873"⟩, ⟨758, "DU/2003/873"⟩, ⟨759, "DU/2003/873"⟩, ⟨797, "DU/2005/1539"⟩, ⟨821, "DU/2003/873"⟩, ⟨853, "DU/2017/1089"⟩, ⟨855, "DU/2015/978"⟩, ⟨856, "DU/2018/1629"⟩, ⟨1036, "DU/1997/939"⟩, ⟨1044, "DU/2018/649"⟩, ⟨1084, "DU/2017/648"⟩, ⟨1111, "DU/1997/939"⟩, ⟨1150, "DU/2015/1844"⟩, ⟨1151, "DU/2015/1844"⟩, ⟨1187, "DU/2015/1844"⟩, ⟨1243, "DU/2015/1844"⟩, ⟨1250, "DU/2018/649"⟩, ⟨1367, "DU/2004/535"⟩, ⟨1368, "DU/2004/535"⟩, ⟨1380, "DU/2024/1685"⟩, ⟨1390, "DU/2018/646"⟩, ⟨1442, "DU/2018/649"⟩, ⟨1502, "DU/1985/142"⟩, ⟨1503, "DU/1989/10"⟩, ⟨1508, "DU/1991/493"⟩, ⟨1512, "DU/1994/591"⟩, ⟨1649, "DU/1992/86"⟩, ⟨1651, "DU/1997/939"⟩, ⟨1652, "DU/2012/855"⟩, ⟨1654, "DU/2024/1685"⟩, ⟨1661, "DU/2019/1680"⟩, ⟨1661, "DU/2024/1685"⟩, ⟨1777, "DU/2003/873"⟩, ⟨1778, "DU/2024/1863"⟩, ⟨1778, "DU/2025/1218"⟩, ⟨1782, "DU/2024/1685"⟩, ⟨1801, "DU/2024/619"⟩, ⟨1822, "DU/2023/295"⟩, ⟨1833, "DU/2023/1598"⟩, ⟨1843, "DU/2026/333"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1501, "DU/1982/146"⟩, ⟨1504, "DU/1989/21"⟩, ⟨1505, "DU/1990/298"⟩, ⟨1506, "DU/1990/344"⟩, ⟨1507, "DU/1990/385"⟩, ⟨1509, "DU/1991/155"⟩, ⟨1510, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_591

import PlLaw.Ext

/-! DU/2023/1963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/91" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2020/2187" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1812" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/883" => .obowiazujacy
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/202" => .uchylony
  | "DU/2023/285" => .uchylony
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨116, "DU/2023/1688"⟩, ⟨116, "DU/2023/1890"⟩, ⟨116, "DU/2023/1963"⟩, ⟨116, "DU/2017/1566"⟩, ⟨116, "DU/2009/1240"⟩, ⟨118, "DU/2023/1890"⟩, ⟨118, "DU/2010/963"⟩, ⟨119, "DU/2010/963"⟩, ⟨120, "DU/2023/1860"⟩, ⟨120, "DU/2020/2320"⟩, ⟨123, "DU/2017/1566"⟩, ⟨125, "DU/2017/1566"⟩, ⟨130, "DU/2020/2320"⟩, ⟨131, "DU/2017/1566"⟩, ⟨138, "DU/2017/1566"⟩, ⟨169, "DU/1994/414"⟩, ⟨170, "DU/1997/553"⟩, ⟨171, "DU/2001/627"⟩, ⟨179, "DU/2001/1148"⟩, ⟨180, "DU/2023/547"⟩, ⟨180, "DU/2023/1053"⟩, ⟨180, "DU/2023/1088"⟩, ⟨180, "DU/2023/1489"⟩, ⟨180, "DU/2013/628"⟩, ⟨181, "DU/2023/1688"⟩, ⟨181, "DU/2023/1890"⟩, ⟨181, "DU/2017/1566"⟩, ⟨267, "DU/2022/883"⟩, ⟨267, "DU/1985/91"⟩, ⟨268, "DU/2020/2187"⟩, ⟨268, "DU/2007/493"⟩, ⟨323, "DU/2017/1566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨116, "DU/2023/1478"⟩, ⟨116, "DU/2023/1270"⟩, ⟨118, "DU/2021/1812"⟩, ⟨120, "DU/2023/285"⟩, ⟨169, "DU/2023/682"⟩, ⟨170, "DU/2022/1138"⟩, ⟨171, "DU/2022/2556"⟩, ⟨179, "DU/2022/1124"⟩, ⟨180, "DU/2023/202"⟩, ⟨181, "DU/2023/1478"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1963

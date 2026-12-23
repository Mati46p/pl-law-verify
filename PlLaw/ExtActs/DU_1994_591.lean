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
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2018/1629"⟩, ⟨5, "DU/2018/1629"⟩, ⟨12, "DU/2018/649"⟩, ⟨14, "DU/2018/1629"⟩, ⟨14, "DU/2018/647"⟩, ⟨19, "DU/2003/873"⟩, ⟨20, "DU/2018/2212"⟩, ⟨58, "DU/2018/1629"⟩, ⟨58, "DU/1995/702"⟩, ⟨239, "DU/2018/649"⟩, ⟨567, "DU/2000/1037"⟩, ⟨598, "DU/2024/1685"⟩, ⟨710, "DU/2024/1685"⟩, ⟨748, "DU/2003/873"⟩, ⟨749, "DU/2003/873"⟩, ⟨761, "DU/2003/873"⟩, ⟨762, "DU/2003/873"⟩, ⟨774, "DU/2003/873"⟩, ⟨775, "DU/2003/873"⟩, ⟨813, "DU/2005/1539"⟩, ⟨837, "DU/2003/873"⟩, ⟨838, "DU/2003/873"⟩, ⟨867, "DU/2017/1089"⟩, ⟨870, "DU/2015/978"⟩, ⟨871, "DU/2018/1629"⟩, ⟨1060, "DU/1997/939"⟩, ⟨1073, "DU/2018/649"⟩, ⟨1122, "DU/2017/648"⟩, ⟨1149, "DU/1997/939"⟩, ⟨1187, "DU/2015/1844"⟩, ⟨1188, "DU/2015/1844"⟩, ⟨1223, "DU/2015/1844"⟩, ⟨1279, "DU/2015/1844"⟩, ⟨1286, "DU/2018/649"⟩, ⟨1422, "DU/2004/535"⟩, ⟨1423, "DU/2004/535"⟩, ⟨1436, "DU/2024/1685"⟩, ⟨1446, "DU/2018/646"⟩, ⟨1502, "DU/2018/649"⟩, ⟨1503, "DU/2018/649"⟩, ⟨1504, "DU/2018/649"⟩, ⟨1563, "DU/1985/142"⟩, ⟨1564, "DU/1989/10"⟩, ⟨1569, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1562, "DU/1982/146"⟩, ⟨1565, "DU/1989/21"⟩, ⟨1566, "DU/1990/298"⟩, ⟨1567, "DU/1990/344"⟩, ⟨1568, "DU/1990/385"⟩, ⟨1570, "DU/1991/155"⟩, ⟨1571, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_591

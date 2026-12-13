import PlLaw.Ext

/-! DU/2023/1506: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1506
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/273" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/595" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/875" => .uchylony
  | "DU/2023/877" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1846"⟩, ⟨0, "DU/2023/595"⟩, ⟨0, "DU/2015/1265"⟩, ⟨14, "DU/2023/553"⟩, ⟨14, "DU/2023/967"⟩, ⟨14, "DU/1994/414"⟩, ⟨21, "DU/1997/348"⟩, ⟨25, "DU/2023/1113"⟩, ⟨25, "DU/2023/1463"⟩, ⟨25, "DU/1997/741"⟩, ⟨28, "DU/2022/2687"⟩, ⟨28, "DU/2023/877"⟩, ⟨28, "DU/2001/627"⟩, ⟨29, "DU/2003/717"⟩, ⟨30, "DU/2023/1113"⟩, ⟨30, "DU/2023/1501"⟩, ⟨30, "DU/2008/1227"⟩, ⟨36, "DU/2023/1394"⟩, ⟨36, "DU/2018/317"⟩, ⟨41, "DU/2021/1093"⟩, ⟨128, "DU/2001/18"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/273"⟩, ⟨14, "DU/2023/682"⟩, ⟨21, "DU/2022/1385"⟩, ⟨25, "DU/2023/344"⟩, ⟨28, "DU/2022/2556"⟩, ⟨29, "DU/2023/977"⟩, ⟨30, "DU/2023/1094"⟩, ⟨36, "DU/2023/875"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1506

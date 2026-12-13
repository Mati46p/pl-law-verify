import PlLaw.Ext

/-! DU/2023/553: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_553
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2021/1538" => .uchylony
  | "DU/2021/2351" => .uchylony
  | "DU/2021/724" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1514" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/273" => .uchylony
  | "DU/2022/503" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/961"⟩, ⟨25, "DU/1994/414"⟩, ⟨26, "DU/2000/1321"⟩, ⟨27, "DU/2022/1846"⟩, ⟨27, "DU/2022/2185"⟩, ⟨27, "DU/2022/2747"⟩, ⟨27, "DU/2003/717"⟩, ⟨35, "DU/2008/1227"⟩, ⟨39, "DU/2016/961"⟩, ⟨50, "DU/2022/1846"⟩, ⟨50, "DU/2022/2185"⟩, ⟨50, "DU/2022/2747"⟩, ⟨50, "DU/2023/553"⟩, ⟨50, "DU/2003/717"⟩, ⟨50, "DU/2015/1265"⟩, ⟨76, "DU/1994/414"⟩, ⟨77, "DU/1994/414"⟩, ⟨78, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/724"⟩, ⟨25, "DU/2021/2351"⟩, ⟨26, "DU/2022/1514"⟩, ⟨27, "DU/2022/503"⟩, ⟨35, "DU/2022/1029"⟩, ⟨40, "DU/2021/1538"⟩, ⟨40, "DU/2018/1496"⟩, ⟨50, "DU/2022/503"⟩, ⟨50, "DU/2022/273"⟩, ⟨76, "DU/2021/2351"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_553

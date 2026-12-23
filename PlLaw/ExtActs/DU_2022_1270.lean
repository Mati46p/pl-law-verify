import PlLaw.Ext

/-! DU/2022/1270: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1270
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/1867" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1129" => .uchylony
  | "DU/2021/2114" => .uchylony
  | "DU/2022/1234" => .uchylony
  | "DU/2022/203" => .uchylony
  | "DU/2022/219" => .obowiazujacy
  | "DU/2022/387" => .uchylony
  | "DU/2022/514" => .uchylony
  | "DU/2022/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/219"⟩, ⟨0, "DU/2004/76"⟩, ⟨4, "DU/1991/464"⟩, ⟨7, "DU/2003/2273"⟩, ⟨13, "DU/2007/427"⟩, ⟨16, "DU/2022/219"⟩, ⟨16, "DU/2022/646"⟩, ⟨21, "DU/2015/349"⟩, ⟨36, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/203"⟩, ⟨4, "DU/2022/514"⟩, ⟨7, "DU/2017/1867"⟩, ⟨13, "DU/2022/387"⟩, ⟨16, "DU/2021/2114"⟩, ⟨16, "DU/2015/308"⟩, ⟨21, "DU/2022/1234"⟩, ⟨36, "DU/2021/1129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1270

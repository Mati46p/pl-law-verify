import PlLaw.Ext

/-! DU/2022/1964: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1964
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1709" => .uchylony
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2022/1692"⟩, ⟨20, "DU/2022/1725"⟩, ⟨20, "DU/2022/1747"⟩, ⟨20, "DU/2022/1768"⟩, ⟨20, "DU/2009/1240"⟩, ⟨21, "DU/2017/730"⟩, ⟨24, "DU/2021/2490"⟩, ⟨24, "DU/2022/1301"⟩, ⟨25, "DU/2022/1265"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1672"⟩, ⟨0, "DU/2003/1966"⟩, ⟨20, "DU/2022/1634"⟩, ⟨21, "DU/2022/1709"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1964

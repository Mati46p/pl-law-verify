import PlLaw.Ext

/-! DU/2022/2414: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2414
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/1964" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/893" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/403"⟩, ⟨35, "DU/2022/1692"⟩, ⟨35, "DU/2022/1725"⟩, ⟨35, "DU/2022/1747"⟩, ⟨35, "DU/2022/1768"⟩, ⟨35, "DU/2022/1964"⟩, ⟨35, "DU/2009/1240"⟩, ⟨38, "DU/2022/1812"⟩, ⟨38, "DU/2022/1933"⟩, ⟨38, "DU/2022/2185"⟩, ⟨38, "DU/2019/2019"⟩, ⟨39, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/893"⟩, ⟨35, "DU/2022/1634"⟩, ⟨38, "DU/2022/1710"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2414

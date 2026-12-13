import PlLaw.Ext

/-! DU/2023/1718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1599" => .uchylony
  | "DU/2022/1608" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2597" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1916"⟩, ⟨4, "DU/2022/2185"⟩, ⟨4, "DU/2023/1617"⟩, ⟨4, "DU/2023/1688"⟩, ⟨4, "DU/2010/857"⟩, ⟨5, "DU/2023/185"⟩, ⟨5, "DU/2023/1234"⟩, ⟨5, "DU/2023/1672"⟩, ⟨5, "DU/2011/814"⟩, ⟨6, "DU/2023/1672"⟩, ⟨6, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1608"⟩, ⟨4, "DU/2022/1599"⟩, ⟨5, "DU/2022/2597"⟩, ⟨6, "DU/2023/900"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1718

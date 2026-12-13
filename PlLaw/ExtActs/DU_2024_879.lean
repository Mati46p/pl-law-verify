import PlLaw.Ext

/-! DU/2024/879: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_879
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/241" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/41" => .uchylony
  | "DU/2023/615" => .uchylony
  | "DU/2024/512" => .uchylony
  | "DU/2024/628" => .uchylony
  | "DU/2024/850" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/648"⟩, ⟨51, "DU/2023/2760"⟩, ⟨51, "DU/1997/926"⟩, ⟨58, "DU/1997/939"⟩, ⟨59, "DU/2024/850"⟩, ⟨59, "DU/1999/930"⟩, ⟨60, "DU/2012/855"⟩, ⟨61, "DU/2015/1712"⟩, ⟨69, "DU/2016/1947"⟩, ⟨95, "DU/2023/2760"⟩, ⟨95, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/241"⟩, ⟨51, "DU/2023/2383"⟩, ⟨58, "DU/2023/2488"⟩, ⟨59, "DU/2024/628"⟩, ⟨60, "DU/2024/512"⟩, ⟨61, "DU/2023/41"⟩, ⟨69, "DU/2023/615"⟩, ⟨95, "DU/2023/2383"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_879

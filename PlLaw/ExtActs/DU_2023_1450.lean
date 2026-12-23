import PlLaw.Ext

/-! DU/2023/1450: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1450
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/106" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2020/333" => .uchylony
  | "DU/2021/648" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/281" => .uchylony
  | "DU/2022/99" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨3, "DU/1982/210"⟩, ⟨4, "DU/1982/217"⟩, ⟨5, "DU/1989/106"⟩, ⟨6, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/333"⟩, ⟨3, "DU/2021/648"⟩, ⟨4, "DU/2022/281"⟩, ⟨5, "DU/2022/99"⟩, ⟨6, "DU/2022/2651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1450

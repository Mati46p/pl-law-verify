import PlLaw.Ext

/-! DU/2022/1557: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1557
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2019/1117" => .uchylony
  | "DU/2021/2351" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/869" => .uchylony
  | "DU/2022/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/88"⟩, ⟨0, "DU/1994/414"⟩, ⟨2, "DU/1960/168"⟩, ⟨98, "DU/2021/2490"⟩, ⟨98, "DU/1991/351"⟩, ⟨106, "DU/2001/42"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2351"⟩, ⟨98, "DU/2021/869"⟩, ⟨106, "DU/2019/1117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1557

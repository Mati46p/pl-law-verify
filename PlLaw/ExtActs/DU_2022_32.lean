import PlLaw.Ext

/-! DU/2022/32: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_32
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/67" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/2021/1376" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1912" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/80"⟩, ⟨15, "DU/1960/67"⟩, ⟨16, "DU/2021/1595"⟩, ⟨16, "DU/1985/60"⟩, ⟨22, "DU/2021/1491"⟩, ⟨22, "DU/2021/2052"⟩, ⟨22, "DU/1960/168"⟩, ⟨25, "DU/1960/168"⟩, ⟨26, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1912"⟩, ⟨16, "DU/2021/1376"⟩, ⟨22, "DU/2021/735"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_32

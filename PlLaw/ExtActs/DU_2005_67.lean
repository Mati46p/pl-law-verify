import PlLaw.Ext

/-! DU/2005/67: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_67
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/67" => .obowiazujacy
  | "DU/2006/824" => .obowiazujacy
  | "DU/2011/735" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1655" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2257" => .uchylony
  | "DU/2021/2328" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2005/67"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2006/824"⟩, ⟨2, "DU/2011/735"⟩, ⟨3, "DU/2021/1655"⟩, ⟨5, "DU/2006/824"⟩, ⟨6, "DU/2011/735"⟩, ⟨7, "DU/2021/1655"⟩, ⟨19, "DU/2021/2328"⟩, ⟨19, "DU/1964/296"⟩, ⟨19, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2021/1805"⟩, ⟨19, "DU/2021/2257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_67

import PlLaw.Ext

/-! DU/2022/25: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_25
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2014/932" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1643" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1598"⟩, ⟨0, "DU/2021/2054"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2019/2019"⟩, ⟨3, "DU/2014/932"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1129"⟩, ⟨3, "DU/2021/1643"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_25

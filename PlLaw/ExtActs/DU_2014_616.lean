import PlLaw.Ext

/-! DU/2014/616: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_616
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/345" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1032" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1088"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/616"⟩, ⟨1, "DU/2023/1088"⟩, ⟨27, "DU/2023/803"⟩, ⟨27, "DU/1960/168"⟩, ⟨270, "DU/2023/1429"⟩, ⟨270, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1032"⟩, ⟨27, "DU/2023/775"⟩, ⟨270, "DU/2023/1550"⟩, ⟨283, "DU/1972/345"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_616

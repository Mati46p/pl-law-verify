import PlLaw.Ext

/-! DU/2025/1863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1070"⟩, ⟨20, "DU/1991/335"⟩, ⟨21, "DU/1997/926"⟩, ⟨23, "DU/2009/1070"⟩, ⟨24, "DU/2001/627"⟩, ⟨27, "DU/2015/881"⟩, ⟨30, "DU/2015/1223"⟩, ⟨35, "DU/2016/1947"⟩, ⟨112, "DU/1991/335"⟩, ⟨112, "DU/2015/1223"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1863

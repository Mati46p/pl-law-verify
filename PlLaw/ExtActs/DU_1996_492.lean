import PlLaw.Ext

/-! DU/1996/492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/497" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨67, "DU/1960/168"⟩, ⟨89, "DU/2009/1240"⟩, ⟨90, "DU/2009/1240"⟩, ⟨91, "DU/2009/1240"⟩, ⟨145, "DU/1974/141"⟩, ⟨150, "DU/1974/141"⟩, ⟨176, "DU/2018/1668"⟩, ⟨211, "DU/1964/93"⟩, ⟨302, "DU/2009/1240"⟩, ⟨388, "DU/2009/1240"⟩, ⟨399, "DU/2024/1473"⟩, ⟨402, "DU/1996/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_492

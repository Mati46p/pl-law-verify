import PlLaw.Ext

/-! DU/2003/1652: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1652
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/23" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/179" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1360"⟩, ⟨47, "DU/1991/131"⟩, ⟨48, "DU/1991/335"⟩, ⟨62, "DU/2001/636"⟩, ⟨65, "DU/2003/789"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨46, "DU/1981/23"⟩, ⟨49, "DU/2000/179"⟩, ⟨50, "DU/2000/1319"⟩, ⟨51, "DU/2000/852"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1652

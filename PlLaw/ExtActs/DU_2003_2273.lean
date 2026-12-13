import PlLaw.Ext

/-! DU/2003/2273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2003/392" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨52, "DU/1991/24"⟩, ⟨53, "DU/1991/444"⟩, ⟨59, "DU/2000/983"⟩, ⟨60, "DU/2001/539"⟩, ⟨65, "DU/2003/392"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨52, "DU/1998/25"⟩, ⟨53, "DU/2000/679"⟩, ⟨65, "DU/2001/764"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2273

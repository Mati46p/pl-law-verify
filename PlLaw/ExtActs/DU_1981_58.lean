import PlLaw.Ext

/-! DU/1981/58: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1981_58
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/117" => .uchylony
  | "DU/1971/249" => .uchylony
  | "DU/1981/58" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/486"⟩, ⟨0, "DU/1981/58"⟩, ⟨3, "DU/1989/192"⟩, ⟨4, "DU/1990/198"⟩, ⟨5, "DU/1995/486"⟩, ⟨9, "DU/1989/192"⟩, ⟨10, "DU/1990/198"⟩, ⟨11, "DU/1995/486"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1985/50"⟩, ⟨2, "DU/1985/162"⟩, ⟨7, "DU/1985/50"⟩, ⟨8, "DU/1985/162"⟩, ⟨95, "DU/1971/249"⟩, ⟨154, "DU/1949/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1981_58

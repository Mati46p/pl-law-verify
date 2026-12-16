import PlLaw.Ext

/-! DU/1991/17: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_17
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1981/154" => .uchylony
  | "DU/1982/18" => .uchylony
  | "DU/1982/216" => .uchylony
  | "DU/1985/277" => .uchylony
  | "DU/1988/84" => .uchylony
  | "DU/1989/105" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/17" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/355"⟩, ⟨0, "DU/1991/17"⟩, ⟨2, "DU/1991/17"⟩, ⟨3, "DU/1996/355"⟩, ⟨5, "DU/1989/178"⟩, ⟨5, "DU/1990/179"⟩, ⟨52, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1981/154"⟩, ⟨5, "DU/1982/18"⟩, ⟨5, "DU/1985/277"⟩, ⟨5, "DU/1988/84"⟩, ⟨5, "DU/1989/105"⟩, ⟨5, "DU/1982/216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_17

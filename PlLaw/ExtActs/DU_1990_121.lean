import PlLaw.Ext

/-! DU/1990/121: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_121
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/436" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨84, "DU/1982/214"⟩, ⟨84, "DU/1984/187"⟩, ⟨84, "DU/1988/132"⟩, ⟨84, "DU/1989/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1985/138"⟩, ⟨0, "DU/1989/24"⟩, ⟨84, "DU/1989/24"⟩, ⟨85, "DU/1984/241"⟩, ⟨85, "DU/1989/175"⟩, ⟨85, "DU/1989/436"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_121

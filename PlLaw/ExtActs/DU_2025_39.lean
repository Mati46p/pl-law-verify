import PlLaw.Ext

/-! DU/2025/39: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_39
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2025/497" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2009/1240"⟩, ⟨49, "DU/1981/101"⟩, ⟨52, "DU/2005/1414"⟩, ⟨60, "DU/2015/1240"⟩, ⟨61, "DU/2015/1240"⟩, ⟨62, "DU/2005/759"⟩, ⟨84, "DU/1974/141"⟩, ⟨105, "DU/1997/679"⟩, ⟨131, "DU/1974/141"⟩, ⟨165, "DU/2009/1240"⟩, ⟨197, "DU/1991/234"⟩, ⟨201, "DU/1991/234"⟩, ⟨202, "DU/1991/234"⟩, ⟨231, "DU/2025/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_39

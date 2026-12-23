import PlLaw.Ext

/-! DU/2005/1020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/124" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/2001/1593" => .uchylony
  | "DU/2001/1799" => .obowiazujacy
  | "DU/2001/856" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2005/288" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1991/425"⟩, ⟨9, "DU/2001/1799"⟩, ⟨9, "DU/2002/1271"⟩, ⟨9, "DU/2005/288"⟩, ⟨9, "DU/1994/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1593"⟩, ⟨0, "DU/1990/124"⟩, ⟨8, "DU/2004/2572"⟩, ⟨9, "DU/2001/856"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1020

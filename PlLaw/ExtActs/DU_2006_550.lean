import PlLaw.Ext

/-! DU/2006/550: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_550
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1985/142" => .obowiazujacy
  | "DU/1986/72" => .obowiazujacy
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/185" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1974/141"⟩, ⟨60, "DU/1974/141"⟩, ⟨106, "DU/1964/296"⟩, ⟨123, "DU/2001/1148"⟩, ⟨124, "DU/1981/123"⟩, ⟨125, "DU/1985/142"⟩, ⟨125, "DU/1986/72"⟩, ⟨125, "DU/1987/181"⟩, ⟨125, "DU/1994/591"⟩, ⟨127, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1998/94"⟩, ⟨126, "DU/1987/185"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_550

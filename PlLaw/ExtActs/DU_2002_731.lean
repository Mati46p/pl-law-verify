import PlLaw.Ext

/-! DU/2002/731: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_731
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1400" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1800"⟩, ⟨18, "DU/2002/185"⟩, ⟨18, "DU/2002/676"⟩, ⟨18, "DU/1990/179"⟩, ⟨23, "DU/2002/365"⟩, ⟨23, "DU/2002/676"⟩, ⟨30, "DU/2002/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2002/58"⟩, ⟨23, "DU/2001/1400"⟩, ⟨23, "DU/1997/739"⟩, ⟨30, "DU/2001/475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_731

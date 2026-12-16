import PlLaw.Ext

/-! DU/2009/1278: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1278
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/760" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2009/120" => .obowiazujacy
  | "DU/2009/669" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨138, "DU/1974/117"⟩, ⟨156, "DU/1991/350"⟩, ⟨157, "DU/1994/36"⟩, ⟨158, "DU/1998/887"⟩, ⟨163, "DU/1998/1117"⟩, ⟨170, "DU/2004/2135"⟩, ⟨174, "DU/2009/120"⟩, ⟨175, "DU/2009/669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1967/220"⟩, ⟨139, "DU/1974/282"⟩, ⟨164, "DU/2003/760"⟩, ⟨165, "DU/2004/1001"⟩, ⟨171, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1278

import PlLaw.Ext

/-! DU/2008/1654: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1654
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨11, "DU/1991/24"⟩, ⟨12, "DU/1994/163"⟩, ⟨15, "DU/1998/887"⟩, ⟨16, "DU/1974/141"⟩, ⟨21, "DU/1999/636"⟩, ⟨28, "DU/1974/141"⟩, ⟨29, "DU/1974/141"⟩, ⟨30, "DU/2003/844"⟩, ⟨30, "DU/1974/141"⟩, ⟨31, "DU/2003/2255"⟩, ⟨38, "DU/2004/2135"⟩, ⟨39, "DU/2006/1121"⟩, ⟨67, "DU/1991/24"⟩, ⟨67, "DU/1999/636"⟩, ⟨67, "DU/2003/2255"⟩, ⟨67, "DU/2006/1121"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨35, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1654

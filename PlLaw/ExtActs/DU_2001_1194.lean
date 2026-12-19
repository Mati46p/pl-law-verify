import PlLaw.Ext

/-! DU/2001/1194: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1194
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/250" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨168, "DU/1999/96"⟩, ⟨194, "DU/1982/19"⟩, ⟨264, "DU/1974/141"⟩, ⟨288, "DU/1992/254"⟩, ⟨298, "DU/1997/557"⟩, ⟨299, "DU/1997/602"⟩, ⟨301, "DU/1997/593"⟩, ⟨305, "DU/1998/1118"⟩, ⟨307, "DU/2000/136"⟩, ⟨308, "DU/2000/239"⟩, ⟨330, "DU/1964/296"⟩, ⟨331, "DU/2000/239"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨296, "DU/1993/250"⟩, ⟨297, "DU/1997/468"⟩, ⟨300, "DU/1997/590"⟩, ⟨306, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1194

import PlLaw.Ext

/-! DU/2004/2407: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2407
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/854" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1974/141"⟩, ⟨11, "DU/1991/234"⟩, ⟨19, "DU/1991/235"⟩, ⟨24, "DU/1991/236"⟩, ⟨28, "DU/1997/776"⟩, ⟨36, "DU/1999/1255"⟩, ⟨37, "DU/2001/1198"⟩, ⟨37, "DU/2002/1271"⟩, ⟨38, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1080"⟩, ⟨10, "DU/1998/94"⟩, ⟨11, "DU/2001/854"⟩, ⟨27, "DU/1995/2"⟩, ⟨46, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2407

import PlLaw.Ext

/-! DU/2010/745: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_745
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/693" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/1085" => .obowiazujacy
  | "DU/2005/398" => .uchylony
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1278" => .obowiazujacy
  | "DU/2009/957" => .obowiazujacy
  | "DU/2010/593" => .uchylony
  | "DU/2010/648" => .uchylony
  | "DU/2010/679" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1085"⟩, ⟨0, "DU/2009/1278"⟩, ⟨2, "DU/1974/117"⟩, ⟨11, "DU/1994/36"⟩, ⟨20, "DU/1994/214"⟩, ⟨26, "DU/1995/433"⟩, ⟨27, "DU/2001/1353"⟩, ⟨44, "DU/2006/710"⟩, ⟨44, "DU/2009/957"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/760"⟩, ⟨0, "DU/2003/1750"⟩, ⟨1, "DU/2004/2416"⟩, ⟨1, "DU/1967/220"⟩, ⟨2, "DU/2010/648"⟩, ⟨5, "DU/2002/693"⟩, ⟨5, "DU/1974/282"⟩, ⟨11, "DU/2004/66"⟩, ⟨20, "DU/2004/67"⟩, ⟨26, "DU/2005/398"⟩, ⟨30, "DU/2010/593"⟩, ⟨30, "DU/2010/679"⟩, ⟨30, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_745

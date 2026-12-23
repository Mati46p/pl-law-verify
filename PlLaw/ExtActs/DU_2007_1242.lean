import PlLaw.Ext

/-! DU/2007/1242: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1242
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1997/944" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/370" => .uchylony
  | "DU/2002/693" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/425" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨140, "DU/1999/1255"⟩, ⟨141, "DU/2001/1353"⟩, ⟨151, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1750"⟩, ⟨120, "DU/2004/2416"⟩, ⟨120, "DU/1967/220"⟩, ⟨121, "DU/2002/693"⟩, ⟨121, "DU/1974/282"⟩, ⟨126, "DU/2002/370"⟩, ⟨126, "DU/2002/2052"⟩, ⟨126, "DU/2003/1750"⟩, ⟨126, "DU/1997/944"⟩, ⟨147, "DU/2006/1218"⟩, ⟨150, "DU/2006/1217"⟩, ⟨151, "DU/2007/425"⟩, ⟨167, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1242

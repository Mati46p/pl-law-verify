import PlLaw.Ext

/-! DU/2007/732: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_732
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2005/1944" => .uchylony
  | "DU/2006/693" => .uchylony
  | "DU/2007/437" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1990/461"⟩, ⟨12, "DU/1996/56"⟩, ⟨15, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2416"⟩, ⟨0, "DU/1967/220"⟩, ⟨8, "DU/2005/1944"⟩, ⟨15, "DU/2007/437"⟩, ⟨16, "DU/2006/693"⟩, ⟨16, "DU/2000/1156"⟩, ⟨17, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_732

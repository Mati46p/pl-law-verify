import PlLaw.Ext

/-! DU/2011/114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/693" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/1367" => .uchylony
  | "DU/2010/230" => .obowiazujacy
  | "DU/2010/593" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/206"⟩, ⟨0, "DU/2010/230"⟩, ⟨15, "DU/1995/433"⟩, ⟨23, "DU/2006/709"⟩, ⟨26, "DU/2007/590"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2004/2416"⟩, ⟨3, "DU/1967/220"⟩, ⟨14, "DU/2002/693"⟩, ⟨14, "DU/1974/282"⟩, ⟨15, "DU/2010/1367"⟩, ⟨16, "DU/2001/679"⟩, ⟨17, "DU/2003/760"⟩, ⟨20, "DU/2010/593"⟩, ⟨20, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_114

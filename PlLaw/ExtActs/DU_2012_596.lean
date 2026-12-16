import PlLaw.Ext

/-! DU/2012/596: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_596
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1994/567" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/792" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/350"⟩, ⟨2, "DU/1992/86"⟩, ⟨3, "DU/1994/567"⟩, ⟨5, "DU/1995/792"⟩, ⟨8, "DU/1997/934"⟩, ⟨12, "DU/1997/943"⟩, ⟨13, "DU/2000/1037"⟩, ⟨19, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/202"⟩, ⟨4, "DU/1995/18"⟩, ⟨16, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_596

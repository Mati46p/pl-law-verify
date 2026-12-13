import PlLaw.Ext

/-! DU/2010/858: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_858
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/442" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2004/1267" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2007/765" => .uchylony
  | "DU/2010/189" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/66" => .obowiazujacy
  | "DU/2010/853" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨122, "DU/1997/934"⟩, ⟨123, "DU/1997/926"⟩, ⟨124, "DU/1999/930"⟩, ⟨130, "DU/2010/66"⟩, ⟨130, "DU/2010/530"⟩, ⟨130, "DU/2010/853"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/65"⟩, ⟨0, "DU/1991/442"⟩, ⟨118, "DU/2004/1267"⟩, ⟨122, "DU/2010/189"⟩, ⟨123, "DU/2005/60"⟩, ⟨124, "DU/2007/765"⟩, ⟨130, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_858

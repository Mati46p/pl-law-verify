import PlLaw.Ext

/-! DU/2011/143: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_143
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/491" => .uchylony
  | "DU/2009/545" => .obowiazujacy
  | "DU/2010/1078" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/759" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/594"⟩, ⟨12, "DU/1992/86"⟩, ⟨13, "DU/2010/1078"⟩, ⟨13, "DU/2010/1228"⟩, ⟨14, "DU/2009/545"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2000/654"⟩, ⟨13, "DU/2010/759"⟩, ⟨13, "DU/2004/177"⟩, ⟨14, "DU/2005/491"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_143

import PlLaw.Ext

/-! DU/2007/747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1775" => .obowiazujacy
  | "DU/2006/1825" => .obowiazujacy
  | "DU/2006/969" => .uchylony
  | "DU/2006/992" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1630"⟩, ⟨0, "DU/2007/427"⟩, ⟨0, "DU/2003/2255"⟩, ⟨36, "DU/2006/1412"⟩, ⟨36, "DU/2006/1775"⟩, ⟨36, "DU/2006/1825"⟩, ⟨36, "DU/1984/268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/992"⟩, ⟨36, "DU/2006/969"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_747

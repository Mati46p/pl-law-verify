import PlLaw.Ext

/-! DU/1997/673: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_673
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1997/164"⟩, ⟨31, "DU/1996/561"⟩, ⟨31, "DU/1996/775"⟩, ⟨31, "DU/1997/184"⟩, ⟨31, "DU/1997/603"⟩, ⟨34, "DU/1996/775"⟩, ⟨35, "DU/1996/561"⟩, ⟨35, "DU/1996/775"⟩, ⟨35, "DU/1997/184"⟩, ⟨35, "DU/1997/603"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_673

import PlLaw.Ext

/-! DU/1997/1079: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_1079
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/349"⟩, ⟨1, "DU/1995/78"⟩, ⟨1, "DU/1997/370"⟩, ⟨1, "DU/1997/505"⟩, ⟨4, "DU/1991/444"⟩, ⟨4, "DU/1992/85"⟩, ⟨4, "DU/1992/254"⟩, ⟨4, "DU/1994/3"⟩, ⟨4, "DU/1994/627"⟩, ⟨4, "DU/1995/713"⟩, ⟨4, "DU/1996/409"⟩, ⟨4, "DU/1997/349"⟩, ⟨4, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_1079

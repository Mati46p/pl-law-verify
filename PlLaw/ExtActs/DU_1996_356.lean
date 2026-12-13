import PlLaw.Ext

/-! DU/1996/356: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_356
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/701" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1981/101"⟩, ⟨13, "DU/1982/214"⟩, ⟨13, "DU/1987/123"⟩, ⟨13, "DU/1989/178"⟩, ⟨13, "DU/1991/443"⟩, ⟨13, "DU/1995/701"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/1985/98"⟩, ⟨13, "DU/1985/262"⟩, ⟨13, "DU/1993/1"⟩, ⟨13, "DU/1995/163"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_356

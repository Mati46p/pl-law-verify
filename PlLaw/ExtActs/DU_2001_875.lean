import PlLaw.Ext

/-! DU/2001/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/3"⟩, ⟨54, "DU/1982/80"⟩, ⟨55, "DU/1984/268"⟩, ⟨59, "DU/1985/91"⟩, ⟨61, "DU/1995/78"⟩, ⟨64, "DU/1995/713"⟩, ⟨68, "DU/1998/1126"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨60, "DU/1990/223"⟩, ⟨69, "DU/2000/1157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_875

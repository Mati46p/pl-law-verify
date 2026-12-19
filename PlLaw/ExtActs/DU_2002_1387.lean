import PlLaw.Ext

/-! DU/2002/1387: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1387
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1996/2" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨246, "DU/1960/168"⟩, ⟨247, "DU/1966/151"⟩, ⟨250, "DU/1982/147"⟩, ⟨279, "DU/1997/926"⟩, ⟨281, "DU/1996/561"⟩, ⟨283, "DU/1997/926"⟩, ⟨285, "DU/1997/776"⟩, ⟨290, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨251, "DU/1984/241"⟩, ⟨270, "DU/1993/50"⟩, ⟨273, "DU/1995/368"⟩, ⟨279, "DU/1996/2"⟩, ⟨282, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1387

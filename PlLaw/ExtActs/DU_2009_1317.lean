import PlLaw.Ext

/-! DU/2009/1317: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1317
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨97, "DU/1982/124"⟩, ⟨98, "DU/1982/145"⟩, ⟨99, "DU/1983/173"⟩, ⟨106, "DU/1991/91"⟩, ⟨108, "DU/1995/702"⟩, ⟨109, "DU/1996/475"⟩, ⟨110, "DU/1997/553"⟩, ⟨116, "DU/1997/926"⟩, ⟨119, "DU/1997/939"⟩, ⟨127, "DU/2002/1661"⟩, ⟨130, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/1991/442"⟩, ⟨128, "DU/2003/424"⟩, ⟨129, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1317

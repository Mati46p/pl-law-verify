import PlLaw.Ext

/-! DU/2014/252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/18" => .uchylony
  | "DU/1997/940" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2009/711" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2014/157" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2011/1175"⟩, ⟨8, "DU/1997/940"⟩, ⟨10, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2003/919"⟩, ⟨10, "DU/2014/157"⟩, ⟨12, "DU/2009/711"⟩, ⟨12, "DU/1995/18"⟩, ⟨22, "DU/1995/18"⟩, ⟨23, "DU/1995/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_252

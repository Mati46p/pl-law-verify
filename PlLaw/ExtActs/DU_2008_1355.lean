import PlLaw.Ext

/-! DU/2008/1355: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1355
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/117" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2007/765" => .uchylony
  | "DU/2007/766" => .obowiazujacy
  | "DU/2008/1320" => .obowiazujacy
  | "DU/2008/410" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/622"⟩, ⟨0, "DU/2004/2703"⟩, ⟨0, "DU/2008/1320"⟩, ⟨40, "DU/2007/766"⟩, ⟨40, "DU/2008/410"⟩, ⟨40, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/2007/765"⟩, ⟨52, "DU/1997/117"⟩, ⟨53, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1355

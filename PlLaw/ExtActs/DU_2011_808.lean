import PlLaw.Ext

/-! DU/2011/808: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_808
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1322" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2010/1725" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨8, "DU/2010/1725"⟩, ⟨8, "DU/2011/235"⟩, ⟨8, "DU/2011/696"⟩, ⟨8, "DU/2002/1673"⟩, ⟨11, "DU/2004/2135"⟩, ⟨12, "DU/2008/1656"⟩, ⟨12, "DU/2011/398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1585"⟩, ⟨8, "DU/2009/1322"⟩, ⟨11, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_808

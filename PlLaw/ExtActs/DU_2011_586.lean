import PlLaw.Ext

/-! DU/2011/586: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_586
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2009/97" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2010/760" => .obowiazujacy
  | "DU/2010/935" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1360"⟩, ⟨71, "DU/2003/789"⟩, ⟨78, "DU/2004/881"⟩, ⟨78, "DU/2009/97"⟩, ⟨78, "DU/2010/760"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/935"⟩, ⟨71, "DU/2007/94"⟩, ⟨72, "DU/2003/2275"⟩, ⟨79, "DU/2004/1800"⟩, ⟨84, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_586

import PlLaw.Ext

/-! DU/2011/1381: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1381
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/625" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2007/905" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2008/585" => .obowiazujacy
  | "DU/2009/817" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨170, "DU/1997/348"⟩, ⟨171, "DU/1997/553"⟩, ⟨172, "DU/2003/789"⟩, ⟨173, "DU/2008/585"⟩, ⟨173, "DU/2010/99"⟩, ⟨173, "DU/2004/1291"⟩, ⟨175, "DU/2007/905"⟩, ⟨175, "DU/2008/357"⟩, ⟨175, "DU/2009/817"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨169, "DU/1989/175"⟩, ⟨170, "DU/2006/625"⟩, ⟨172, "DU/2007/94"⟩, ⟨173, "DU/2007/404"⟩, ⟨174, "DU/2004/1800"⟩, ⟨175, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1381

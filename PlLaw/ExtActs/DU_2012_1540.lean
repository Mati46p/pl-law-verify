import PlLaw.Ext

/-! DU/2012/1540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/10" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/27" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2008/1316" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2012/596" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1353"⟩, ⟨0, "DU/2008/1316"⟩, ⟨25, "DU/1989/10"⟩, ⟨26, "DU/1991/350"⟩, ⟨31, "DU/1992/86"⟩, ⟨34, "DU/1995/792"⟩, ⟨34, "DU/2006/1353"⟩, ⟨34, "DU/2012/596"⟩, ⟨35, "DU/1998/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/1992/27"⟩, ⟨26, "DU/2012/361"⟩, ⟨31, "DU/2011/397"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1540

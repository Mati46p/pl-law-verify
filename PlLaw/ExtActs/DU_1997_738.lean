import PlLaw.Ext

/-! DU/1997/738: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_738
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/738" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1801" => .uchylony
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/581" => .uchylony
  | "DU/2016/176" => .uchylony
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/296" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/178"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/738"⟩, ⟨1, "DU/2016/178"⟩, ⟨6, "DU/2010/857"⟩, ⟨62, "DU/2004/2135"⟩, ⟨94, "DU/2012/1529"⟩, ⟨94, "DU/2015/1830"⟩, ⟨98, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨0, "DU/2014/1801"⟩, ⟨6, "DU/2016/176"⟩, ⟨62, "DU/2015/581"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_738

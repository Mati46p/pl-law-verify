import PlLaw.Ext

/-! DU/2015/1839: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1839
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/121" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/349"⟩, ⟨17, "DU/2015/378"⟩, ⟨20, "DU/2015/378"⟩, ⟨29, "DU/2015/378"⟩, ⟨45, "DU/2015/378"⟩, ⟨59, "DU/1974/141"⟩, ⟨176, "DU/2012/1529"⟩, ⟨176, "DU/2015/1830"⟩, ⟨187, "DU/1964/93"⟩, ⟨188, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨59, "DU/2014/1502"⟩, ⟨187, "DU/2014/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1839

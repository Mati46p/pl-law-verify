import PlLaw.Ext

/-! DU/2002/2074: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2074
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/1983/173"⟩, ⟨40, "DU/1997/776"⟩, ⟨41, "DU/1997/934"⟩, ⟨44, "DU/1964/93"⟩, ⟨47, "DU/1997/939"⟩, ⟨52, "DU/1998/1118"⟩, ⟨58, "DU/1999/636"⟩, ⟨61, "DU/1974/141"⟩, ⟨85, "DU/2002/1287"⟩, ⟨96, "DU/1983/173"⟩, ⟨96, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/1974/157"⟩, ⟨34, "DU/1996/2"⟩, ⟨37, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2074

import PlLaw.Ext

/-! DU/1998/431: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_431
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/99" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/110"⟩, ⟨0, "DU/1997/661"⟩, ⟨3, "DU/1985/85"⟩, ⟨3, "DU/1990/206"⟩, ⟨3, "DU/1997/272"⟩, ⟨4, "DU/1997/255"⟩, ⟨4, "DU/1997/403"⟩, ⟨4, "DU/1997/569"⟩, ⟨4, "DU/1997/692"⟩, ⟨4, "DU/1997/770"⟩, ⟨4, "DU/1997/776"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1983/99"⟩, ⟨3, "DU/1991/450"⟩, ⟨4, "DU/1997/128"⟩, ⟨4, "DU/1997/153"⟩, ⟨4, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_431

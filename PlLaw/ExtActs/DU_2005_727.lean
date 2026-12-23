import PlLaw.Ext

/-! DU/2005/727: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_727
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/754" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2002/447" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/1997/939"⟩, ⟨76, "DU/1997/926"⟩, ⟨81, "DU/2004/2703"⟩, ⟨82, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/95"⟩, ⟨71, "DU/2002/447"⟩, ⟨71, "DU/1997/754"⟩, ⟨72, "DU/2002/665"⟩, ⟨76, "DU/2005/60"⟩, ⟨81, "DU/2004/2390"⟩, ⟨84, "DU/1999/95"⟩, ⟨87, "DU/1999/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_727

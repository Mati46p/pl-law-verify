import PlLaw.Ext

/-! DU/2018/1432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1990/95"⟩, ⟨51, "DU/1964/296"⟩, ⟨62, "DU/1966/151"⟩, ⟨90, "DU/2011/112"⟩, ⟨93, "DU/2011/112"⟩, ⟨95, "DU/2011/112"⟩, ⟨100, "DU/1990/95"⟩, ⟨101, "DU/1984/268"⟩, ⟨101, "DU/1991/31"⟩, ⟨101, "DU/2002/1682"⟩, ⟨103, "DU/2008/1458"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/1990/95"⟩, ⟨111, "DU/1998/576"⟩, ⟨116, "DU/1998/578"⟩, ⟨123, "DU/2009/1240"⟩, ⟨148, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨130, "DU/2003/1966"⟩, ⟨139, "DU/2003/1966"⟩, ⟨145, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1432

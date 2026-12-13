import PlLaw.Ext

/-! DU/2008/1318: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1318
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/2681" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2007/74" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨67, "DU/1966/151"⟩, ⟨82, "DU/1995/702"⟩, ⟨85, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/60"⟩, ⟨67, "DU/2005/1954"⟩, ⟨75, "DU/2004/65"⟩, ⟨75, "DU/1991/442"⟩, ⟨82, "DU/2004/2681"⟩, ⟨85, "DU/2007/74"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1318

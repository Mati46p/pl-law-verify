import PlLaw.Ext

/-! DU/2002/1805: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1805
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/1267" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨4, "DU/1999/1255"⟩, ⟨4, "DU/2000/239"⟩, ⟨4, "DU/2001/924"⟩, ⟨4, "DU/2001/1784"⟩, ⟨4, "DU/2002/676"⟩, ⟨4, "DU/2002/1267"⟩, ⟨4, "DU/2002/1802"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1805

import PlLaw.Ext

/-! DU/2002/1386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/251" => .uchylony
  | "DU/1995/471" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/2000/1166" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1799" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨35, "DU/2001/1198"⟩, ⟨35, "DU/2002/1271"⟩, ⟨133, "DU/2000/306"⟩, ⟨133, "DU/2001/924"⟩, ⟨133, "DU/2001/1799"⟩, ⟨191, "DU/1974/141"⟩, ⟨195, "DU/1997/770"⟩, ⟨195, "DU/2002/1145"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨133, "DU/2002/984"⟩, ⟨195, "DU/1993/251"⟩, ⟨195, "DU/1995/471"⟩, ⟨195, "DU/2000/489"⟩, ⟨195, "DU/2000/1166"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1386

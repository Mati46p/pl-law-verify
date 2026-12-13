import PlLaw.Ext

/-! DU/2002/1089: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1089
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/786" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2001/971" => .obowiazujacy
  | "DU/2002/128" => .uchylony
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1060"⟩, ⟨0, "DU/2001/497"⟩, ⟨0, "DU/2001/971"⟩, ⟨0, "DU/2002/220"⟩, ⟨52, "DU/2001/1802"⟩, ⟨52, "DU/1997/604"⟩, ⟨75, "DU/2001/1802"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/602"⟩, ⟨0, "DU/2002/984"⟩, ⟨52, "DU/2001/857"⟩, ⟨75, "DU/2001/499"⟩, ⟨75, "DU/2001/786"⟩, ⟨75, "DU/2002/128"⟩, ⟨75, "DU/2002/984"⟩, ⟨79, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1089

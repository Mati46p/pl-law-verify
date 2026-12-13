import PlLaw.Ext

/-! DU/2006/1472: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1472
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/217" => .obowiazujacy
  | "DU/1989/106" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/927" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/217"⟩, ⟨0, "DU/1997/769"⟩, ⟨0, "DU/1998/668"⟩, ⟨1, "DU/1989/106"⟩, ⟨1, "DU/1989/115"⟩, ⟨1, "DU/1997/769"⟩, ⟨2, "DU/2002/1271"⟩, ⟨2, "DU/1996/3"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2002/927"⟩, ⟨2, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1472

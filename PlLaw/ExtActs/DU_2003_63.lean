import PlLaw.Ext

/-! DU/2003/63: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_63
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/2" => .uchylony
  | "DU/1995/221" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2002/1730" => .obowiazujacy
  | "DU/2002/2055" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/770"⟩, ⟨0, "DU/2001/45"⟩, ⟨4, "DU/2000/948"⟩, ⟨4, "DU/2001/1086"⟩, ⟨4, "DU/2001/1802"⟩, ⟨4, "DU/2002/1730"⟩, ⟨4, "DU/2002/2055"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/2"⟩, ⟨0, "DU/1995/221"⟩, ⟨0, "DU/1998/1112"⟩, ⟨0, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_63

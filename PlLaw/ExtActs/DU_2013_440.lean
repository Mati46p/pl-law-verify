import PlLaw.Ext

/-! DU/2013/440: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_440
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1637" => .uchylony
  | "DU/2004/2609" => .obowiazujacy
  | "DU/2005/904" => .uchylony
  | "DU/2007/1436" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2002/1112"⟩, ⟨22, "DU/2004/2609"⟩, ⟨78, "DU/2002/1360"⟩, ⟨254, "DU/2002/1360"⟩, ⟨451, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2003/1637"⟩, ⟨62, "DU/2005/904"⟩, ⟨62, "DU/2007/1436"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_440

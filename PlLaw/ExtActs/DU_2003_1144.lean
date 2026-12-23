import PlLaw.Ext

/-! DU/2003/1144: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1144
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/369" => .uchylony
  | "DU/1999/752" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1408" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1362" => .uchylony
  | "DU/2002/976" => .obowiazujacy
  | "DU/2003/450" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨62, "DU/2001/320"⟩, ⟨62, "DU/2001/1438"⟩, ⟨62, "DU/2002/976"⟩, ⟨62, "DU/2003/450"⟩, ⟨68, "DU/2002/1145"⟩, ⟨68, "DU/2003/450"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1350"⟩, ⟨62, "DU/1999/752"⟩, ⟨62, "DU/2001/1350"⟩, ⟨62, "DU/1997/369"⟩, ⟨68, "DU/2001/634"⟩, ⟨68, "DU/2001/1408"⟩, ⟨68, "DU/2002/1362"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1144

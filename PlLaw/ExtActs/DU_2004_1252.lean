import PlLaw.Ext

/-! DU/2004/1252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/1" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2025/620"⟩, ⟨6, "DU/1998/887"⟩, ⟨7, "DU/2003/2255"⟩, ⟨7, "DU/2014/567"⟩, ⟨7, "DU/2025/620"⟩, ⟨9, "DU/1998/1118"⟩, ⟨9, "DU/2025/620"⟩, ⟨11, "DU/2025/620"⟩, ⟨13, "DU/1997/628"⟩, ⟨133, "DU/2001/1793"⟩, ⟨146, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨109, "DU/1995/1"⟩, ⟨134, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1252

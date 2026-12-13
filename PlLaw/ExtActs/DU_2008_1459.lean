import PlLaw.Ext

/-! DU/2008/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/1115" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/266" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2008/1420" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2001/733"⟩, ⟨29, "DU/2001/733"⟩, ⟨133, "DU/2008/1058"⟩, ⟨159, "DU/2004/1546"⟩, ⟨180, "DU/1991/350"⟩, ⟨181, "DU/1996/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2005/266"⟩, ⟨133, "DU/2007/1655"⟩, ⟨133, "DU/2008/1420"⟩, ⟨133, "DU/2004/177"⟩, ⟨180, "DU/2000/176"⟩, ⟨181, "DU/2003/1115"⟩, ⟨185, "DU/1998/1121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1459

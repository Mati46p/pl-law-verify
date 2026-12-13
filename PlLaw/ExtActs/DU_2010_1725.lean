import PlLaw.Ext

/-! DU/2010/1725: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1725
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1243" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1322" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/609" => .obowiazujacy
  | "DU/2010/307" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨118, "DU/1991/350"⟩, ⟨119, "DU/1998/887"⟩, ⟨123, "DU/2002/1673"⟩, ⟨126, "DU/2004/2135"⟩, ⟨129, "DU/2007/589"⟩, ⟨134, "DU/2009/33"⟩, ⟨135, "DU/2009/609"⟩, ⟨137, "DU/2007/1243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/415"⟩, ⟨0, "DU/2004/1001"⟩, ⟨118, "DU/2010/307"⟩, ⟨119, "DU/2009/1585"⟩, ⟨123, "DU/2009/1322"⟩, ⟨126, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1725

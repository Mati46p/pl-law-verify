import PlLaw.Ext

/-! DU/2004/873: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_873
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/24"⟩, ⟨130, "DU/1996/585"⟩, ⟨130, "DU/1996/771"⟩, ⟨131, "DU/2003/1568"⟩, ⟨131, "DU/2003/1864"⟩, ⟨131, "DU/2004/624"⟩, ⟨131, "DU/1997/943"⟩, ⟨139, "DU/2001/539"⟩, ⟨139, "DU/2003/2273"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/25"⟩, ⟨131, "DU/2003/1548"⟩, ⟨131, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_873

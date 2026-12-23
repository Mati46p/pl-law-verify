import PlLaw.Ext

/-! DU/2004/624: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_624
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/329" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/603" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/514" => .uchylony
  | "DU/2004/177" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/464"⟩, ⟨18, "DU/1991/425"⟩, ⟨22, "DU/2003/1568"⟩, ⟨22, "DU/2003/1864"⟩, ⟨22, "DU/1997/943"⟩, ⟨25, "DU/2003/64"⟩, ⟨26, "DU/2003/1143"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/603"⟩, ⟨18, "DU/1996/329"⟩, ⟨19, "DU/2003/514"⟩, ⟨19, "DU/1995/1"⟩, ⟨22, "DU/2003/1548"⟩, ⟨22, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_624

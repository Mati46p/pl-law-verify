import PlLaw.Ext

/-! DU/2009/1052: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1052
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1991/425"⟩, ⟨8, "DU/2002/1679"⟩, ⟨8, "DU/2004/2407"⟩, ⟨8, "DU/2005/1314"⟩, ⟨9, "DU/1974/141"⟩, ⟨17, "DU/1974/141"⟩, ⟨25, "DU/1991/350"⟩, ⟨30, "DU/1992/86"⟩, ⟨31, "DU/2002/1674"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2004/2572"⟩, ⟨9, "DU/1998/94"⟩, ⟨25, "DU/2000/176"⟩, ⟨30, "DU/2000/654"⟩, ⟨32, "DU/2008/415"⟩, ⟨32, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1052

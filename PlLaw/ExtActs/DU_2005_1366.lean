import PlLaw.Ext

/-! DU/2005/1366: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1366
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/624" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2703"⟩, ⟨0, "DU/2005/565"⟩, ⟨0, "DU/2005/788"⟩, ⟨181, "DU/1991/350"⟩, ⟨186, "DU/1997/776"⟩, ⟨187, "DU/1998/887"⟩, ⟨197, "DU/1998/930"⟩, ⟨200, "DU/2002/1673"⟩, ⟨204, "DU/2002/1674"⟩, ⟨205, "DU/2003/1143"⟩, ⟨205, "DU/2004/624"⟩, ⟨208, "DU/2004/593"⟩, ⟨219, "DU/2004/2135"⟩, ⟨257, "DU/2002/1679"⟩, ⟨257, "DU/2004/2407"⟩, ⟨257, "DU/2005/1314"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1001"⟩, ⟨181, "DU/2000/176"⟩, ⟨205, "DU/2004/1001"⟩, ⟨227, "DU/2005/732"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1366

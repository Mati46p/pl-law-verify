import PlLaw.Ext

/-! DU/2007/792: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_792
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/267" => .uchylony
  | "DU/2006/1615" => .obowiazujacy
  | "DU/2007/318" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨6, "DU/2006/1615"⟩, ⟨6, "DU/2007/318"⟩, ⟨6, "DU/1999/636"⟩, ⟨9, "DU/2002/1673"⟩, ⟨12, "DU/2002/1679"⟩, ⟨12, "DU/2004/2407"⟩, ⟨12, "DU/2005/1314"⟩, ⟨13, "DU/2006/1615"⟩, ⟨13, "DU/2007/318"⟩, ⟨13, "DU/1999/636"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/74"⟩, ⟨6, "DU/2005/267"⟩, ⟨13, "DU/2005/267"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_792

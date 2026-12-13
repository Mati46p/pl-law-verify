import PlLaw.Ext

/-! DU/2005/2251: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_2251
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/2057" => .uchylony
  | "DU/2003/1953" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/2086" => .uchylony
  | "DU/2005/1364" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2005/954" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/789"⟩, ⟨3, "DU/1985/60"⟩, ⟨15, "DU/2003/789"⟩, ⟨23, "DU/2004/1206"⟩, ⟨23, "DU/2005/759"⟩, ⟨24, "DU/2003/721"⟩, ⟨24, "DU/2003/2124"⟩, ⟨24, "DU/2005/954"⟩, ⟨24, "DU/2005/1462"⟩, ⟨26, "DU/1985/60"⟩, ⟨27, "DU/1998/668"⟩, ⟨27, "DU/2000/136"⟩, ⟨27, "DU/2003/1953"⟩, ⟨27, "DU/2003/2124"⟩, ⟨27, "DU/2005/1364"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2004/2086"⟩, ⟨27, "DU/1997/780"⟩, ⟨27, "DU/1998/983"⟩, ⟨27, "DU/2002/1826"⟩, ⟨27, "DU/2002/2057"⟩, ⟨27, "DU/2003/1966"⟩, ⟨27, "DU/2005/1420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_2251

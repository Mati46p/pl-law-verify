import PlLaw.Ext

/-! DU/2007/558: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_558
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1997" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2006/826" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨67, "DU/1971/114"⟩, ⟨68, "DU/1992/254"⟩, ⟨75, "DU/1994/214"⟩, ⟨82, "DU/1998/1118"⟩, ⟨85, "DU/2002/1112"⟩, ⟨86, "DU/2005/1485"⟩, ⟨86, "DU/2006/469"⟩, ⟨86, "DU/2006/826"⟩, ⟨86, "DU/2007/48"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1997"⟩, ⟨68, "DU/2002/1440"⟩, ⟨75, "DU/2004/67"⟩, ⟨82, "DU/2004/353"⟩, ⟨85, "DU/2006/696"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_558

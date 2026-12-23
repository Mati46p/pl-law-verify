import PlLaw.Ext

/-! DU/2007/791: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_791
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2005/1412" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1846" => .obowiazujacy
  | "DU/2006/626" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2007/769" => .obowiazujacy
  | "DU/2007/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/776"⟩, ⟨73, "DU/1991/24"⟩, ⟨74, "DU/1991/350"⟩, ⟨75, "DU/1991/425"⟩, ⟨76, "DU/2007/95"⟩, ⟨76, "DU/2007/125"⟩, ⟨76, "DU/2007/769"⟩, ⟨76, "DU/1998/887"⟩, ⟨83, "DU/2005/1412"⟩, ⟨83, "DU/2006/626"⟩, ⟨83, "DU/2006/1846"⟩, ⟨84, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨73, "DU/1998/25"⟩, ⟨74, "DU/2000/176"⟩, ⟨75, "DU/2004/2572"⟩, ⟨76, "DU/2007/74"⟩, ⟨79, "DU/2004/1001"⟩, ⟨82, "DU/2005/2104"⟩, ⟨84, "DU/2004/353"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_791

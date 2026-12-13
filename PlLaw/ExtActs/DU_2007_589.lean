import PlLaw.Ext

/-! DU/2007/589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1362" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/953" => .uchylony
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/2081" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1641" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/564" => .uchylony
  | "DU/2005/926" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/233" => .uchylony
  | "DU/2007/425" => .uchylony
  | "DU/2007/571" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2007/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨51, "DU/1974/141"⟩, ⟨80, "DU/2001/811"⟩, ⟨83, "DU/1974/141"⟩, ⟨84, "DU/1974/141"⟩, ⟨89, "DU/1974/141"⟩, ⟨106, "DU/1960/168"⟩, ⟨113, "DU/2007/95"⟩, ⟨113, "DU/2007/125"⟩, ⟨113, "DU/1998/887"⟩, ⟨130, "DU/2001/1148"⟩, ⟨351, "DU/1974/141"⟩, ⟨357, "DU/2007/561"⟩, ⟨357, "DU/2007/571"⟩, ⟨357, "DU/2006/1592"⟩, ⟨367, "DU/2006/1592"⟩, ⟨375, "DU/2006/1592"⟩, ⟨420, "DU/1974/141"⟩, ⟨429, "DU/1974/141"⟩, ⟨562, "DU/1964/296"⟩, ⟨582, "DU/1966/151"⟩, ⟨585, "DU/1974/141"⟩, ⟨600, "DU/1982/214"⟩, ⟨606, "DU/1994/163"⟩, ⟨607, "DU/1997/553"⟩, ⟨611, "DU/1997/555"⟩, ⟨615, "DU/2001/1148"⟩, ⟨620, "DU/2003/1608"⟩, ⟨620, "DU/2004/959"⟩, ⟨635, "DU/1974/141"⟩, ⟨651, "DU/2001/1405"⟩, ⟨651, "DU/2001/1800"⟩, ⟨651, "DU/2002/1360"⟩, ⟨651, "DU/2003/1652"⟩, ⟨651, "DU/2003/2081"⟩, ⟨651, "DU/2005/1399"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2001/1080"⟩, ⟨80, "DU/2007/233"⟩, ⟨83, "DU/1998/94"⟩, ⟨89, "DU/2004/1001"⟩, ⟨106, "DU/2000/1071"⟩, ⟨113, "DU/2007/74"⟩, ⟨139, "DU/2004/1001"⟩, ⟨268, "DU/2004/1001"⟩, ⟨357, "DU/2007/425"⟩, ⟨582, "DU/2005/1954"⟩, ⟨585, "DU/1998/94"⟩, ⟨600, "DU/2001/953"⟩, ⟨606, "DU/1996/335"⟩, ⟨612, "DU/2004/1641"⟩, ⟨612, "DU/1999/802"⟩, ⟨623, "DU/2004/1001"⟩, ⟨651, "DU/2001/1362"⟩, ⟨651, "DU/2004/1808"⟩, ⟨651, "DU/2005/564"⟩, ⟨651, "DU/2005/926"⟩, ⟨651, "DU/1981/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_589

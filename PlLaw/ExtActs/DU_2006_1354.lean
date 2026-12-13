import PlLaw.Ext

/-! DU/2006/1354: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1354
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1996/2" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/903" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/266" => .uchylony
  | "DU/2005/626" => .obowiazujacy
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1193" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/602" => .obowiazujacy
  | "DU/2006/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/350"⟩, ⟨7, "DU/2004/1492"⟩, ⟨7, "DU/1994/388"⟩, ⟨8, "DU/1994/414"⟩, ⟨9, "DU/2005/626"⟩, ⟨9, "DU/2006/602"⟩, ⟨9, "DU/2006/1193"⟩, ⟨9, "DU/2001/733"⟩, ⟨12, "DU/2002/1922"⟩, ⟨12, "DU/2004/1546"⟩, ⟨19, "DU/2003/2255"⟩, ⟨20, "DU/1991/425"⟩, ⟨34, "DU/1997/553"⟩, ⟨50, "DU/1994/414"⟩, ⟨93, "DU/1991/350"⟩, ⟨98, "DU/2002/1922"⟩, ⟨98, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2000/176"⟩, ⟨7, "DU/2000/903"⟩, ⟨8, "DU/2006/1118"⟩, ⟨8, "DU/2006/1217"⟩, ⟨9, "DU/2005/266"⟩, ⟨12, "DU/2004/177"⟩, ⟨19, "DU/2006/992"⟩, ⟨20, "DU/2004/2572"⟩, ⟨20, "DU/2005/1365"⟩, ⟨93, "DU/2000/176"⟩, ⟨94, "DU/2000/131"⟩, ⟨94, "DU/1995/18"⟩, ⟨95, "DU/1996/2"⟩, ⟨98, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1354

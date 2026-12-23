import PlLaw.Ext

/-! DU/2007/125: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_125
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/750" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2004/1688" => .uchylony
  | "DU/2004/291" => .uchylony
  | "DU/2004/574" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2005/1992" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/2255" => .uchylony
  | "DU/2005/807" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/64" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2007/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨21, "DU/2006/1043"⟩, ⟨24, "DU/1985/91"⟩, ⟨34, "DU/1989/163"⟩, ⟨39, "DU/1991/131"⟩, ⟨53, "DU/2007/95"⟩, ⟨53, "DU/1998/887"⟩, ⟨59, "DU/2006/1658"⟩, ⟨62, "DU/2004/959"⟩, ⟨65, "DU/2006/1600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1548"⟩, ⟨20, "DU/2005/1992"⟩, ⟨20, "DU/1956/254"⟩, ⟨21, "DU/2006/993"⟩, ⟨21, "DU/1974/85"⟩, ⟨24, "DU/1999/750"⟩, ⟨27, "DU/2004/1688"⟩, ⟨27, "DU/1986/180"⟩, ⟨34, "DU/2005/2027"⟩, ⟨34, "DU/2006/1217"⟩, ⟨39, "DU/2003/1502"⟩, ⟨42, "DU/1991/258"⟩, ⟨45, "DU/2005/1947"⟩, ⟨45, "DU/1994/96"⟩, ⟨53, "DU/2007/74"⟩, ⟨59, "DU/2005/2019"⟩, ⟨59, "DU/2005/2255"⟩, ⟨59, "DU/2006/1217"⟩, ⟨59, "DU/2001/1229"⟩, ⟨62, "DU/2004/291"⟩, ⟨62, "DU/2006/64"⟩, ⟨65, "DU/2004/574"⟩, ⟨65, "DU/2005/807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_125

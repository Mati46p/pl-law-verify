import PlLaw.Ext

/-! DU/2003/533: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_533
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1965/102" => .uchylony
  | "DU/1984/201" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/40" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/688" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/1184" => .obowiazujacy
  | "DU/2002/1239" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/33" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/741"⟩, ⟨1, "DU/1997/770"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/2002/676"⟩, ⟨1, "DU/2002/1184"⟩, ⟨8, "DU/1992/254"⟩, ⟨8, "DU/1994/3"⟩, ⟨8, "DU/1994/163"⟩, ⟨8, "DU/1994/591"⟩, ⟨8, "DU/1996/110"⟩, ⟨8, "DU/1997/661"⟩, ⟨8, "DU/1997/770"⟩, ⟨8, "DU/1997/943"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/1998/1115"⟩, ⟨8, "DU/2000/1268"⟩, ⟨8, "DU/2000/1314"⟩, ⟨8, "DU/2001/924"⟩, ⟨8, "DU/2001/1129"⟩, ⟨8, "DU/2001/1383"⟩, ⟨8, "DU/2002/33"⟩, ⟨8, "DU/2002/1271"⟩, ⟨8, "DU/2002/1683"⟩, ⟨11, "DU/1984/201"⟩, ⟨11, "DU/1999/286"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1992/40"⟩, ⟨1, "DU/1996/44"⟩, ⟨1, "DU/1997/590"⟩, ⟨1, "DU/1997/688"⟩, ⟨1, "DU/1965/102"⟩, ⟨8, "DU/1990/385"⟩, ⟨8, "DU/1992/314"⟩, ⟨8, "DU/1994/509"⟩, ⟨8, "DU/1996/34"⟩, ⟨8, "DU/1997/153"⟩, ⟨8, "DU/1997/590"⟩, ⟨8, "DU/1998/310"⟩, ⟨8, "DU/2001/1193"⟩, ⟨8, "DU/2002/1239"⟩, ⟨13, "DU/1990/385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_533

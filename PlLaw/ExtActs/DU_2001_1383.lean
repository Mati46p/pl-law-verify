import PlLaw.Ext

/-! DU/2001/1383: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1383
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/158" => .uchylony
  | "DU/1990/120" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/935" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/28" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/969" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1115"⟩, ⟨0, "DU/1999/636"⟩, ⟨0, "DU/1999/729"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/698"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/969"⟩, ⟨0, "DU/2001/1382"⟩, ⟨44, "DU/1996/496"⟩, ⟨44, "DU/1997/152"⟩, ⟨44, "DU/1998/668"⟩, ⟨56, "DU/1992/254"⟩, ⟨56, "DU/1994/3"⟩, ⟨56, "DU/1994/163"⟩, ⟨56, "DU/1994/591"⟩, ⟨56, "DU/1996/110"⟩, ⟨56, "DU/1997/661"⟩, ⟨56, "DU/1997/770"⟩, ⟨56, "DU/1997/943"⟩, ⟨56, "DU/1998/668"⟩, ⟨56, "DU/1998/1115"⟩, ⟨56, "DU/2000/1268"⟩, ⟨56, "DU/2000/1314"⟩, ⟨56, "DU/2001/924"⟩, ⟨56, "DU/2001/1129"⟩, ⟨59, "DU/1994/591"⟩, ⟨59, "DU/1996/110"⟩, ⟨59, "DU/1997/661"⟩, ⟨59, "DU/1997/769"⟩, ⟨59, "DU/1997/1041"⟩, ⟨59, "DU/1998/668"⟩, ⟨59, "DU/1998/756"⟩, ⟨59, "DU/1998/1115"⟩, ⟨59, "DU/2000/136"⟩, ⟨59, "DU/2000/948"⟩, ⟨59, "DU/2000/1193"⟩, ⟨59, "DU/2000/1268"⟩, ⟨59, "DU/2001/45"⟩, ⟨59, "DU/2001/961"⟩, ⟨59, "DU/2001/1382"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1207"⟩, ⟨44, "DU/1989/158"⟩, ⟨44, "DU/1990/120"⟩, ⟨56, "DU/1990/385"⟩, ⟨56, "DU/1992/314"⟩, ⟨56, "DU/1994/509"⟩, ⟨56, "DU/1996/34"⟩, ⟨56, "DU/1997/153"⟩, ⟨56, "DU/1997/590"⟩, ⟨56, "DU/1998/310"⟩, ⟨56, "DU/2001/1193"⟩, ⟨59, "DU/1991/408"⟩, ⟨59, "DU/1992/315"⟩, ⟨59, "DU/1995/682"⟩, ⟨59, "DU/1999/255"⟩, ⟨59, "DU/1999/935"⟩, ⟨59, "DU/2000/28"⟩, ⟨59, "DU/2000/489"⟩, ⟨59, "DU/2001/1083"⟩, ⟨59, "DU/2001/1193"⟩, ⟨59, "DU/2001/1207"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1383

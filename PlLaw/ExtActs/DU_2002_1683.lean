import PlLaw.Ext

/-! DU/2002/1683: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1683
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/58" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/390" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/965" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/581" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1615" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/388" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/1239" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/33" => .obowiazujacy
  | "DU/2002/362" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/84" => .uchylony
  | "DU/2002/967" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/31"⟩, ⟨30, "DU/1996/390"⟩, ⟨30, "DU/1997/943"⟩, ⟨30, "DU/1998/668"⟩, ⟨30, "DU/1999/965"⟩, ⟨30, "DU/2000/581"⟩, ⟨30, "DU/2002/253"⟩, ⟨30, "DU/1981/58"⟩, ⟨31, "DU/2002/676"⟩, ⟨31, "DU/2002/1271"⟩, ⟨32, "DU/1992/254"⟩, ⟨32, "DU/1994/3"⟩, ⟨32, "DU/1994/163"⟩, ⟨32, "DU/1994/591"⟩, ⟨32, "DU/1996/110"⟩, ⟨32, "DU/1997/661"⟩, ⟨32, "DU/1997/770"⟩, ⟨32, "DU/1997/943"⟩, ⟨32, "DU/1998/668"⟩, ⟨32, "DU/1998/1115"⟩, ⟨32, "DU/2000/1268"⟩, ⟨32, "DU/2000/1314"⟩, ⟨32, "DU/2001/924"⟩, ⟨32, "DU/2001/1129"⟩, ⟨32, "DU/2001/1383"⟩, ⟨32, "DU/2002/33"⟩, ⟨32, "DU/2002/1271"⟩, ⟨33, "DU/1996/496"⟩, ⟨33, "DU/1997/943"⟩, ⟨33, "DU/1998/759"⟩, ⟨33, "DU/1998/1126"⟩, ⟨33, "DU/2000/136"⟩, ⟨33, "DU/2000/239"⟩, ⟨33, "DU/2000/1104"⟩, ⟨33, "DU/2000/1268"⟩, ⟨33, "DU/2000/1320"⟩, ⟨33, "DU/2001/1194"⟩, ⟨33, "DU/2001/1615"⟩, ⟨33, "DU/2002/362"⟩, ⟨33, "DU/2002/1185"⟩, ⟨33, "DU/1991/425"⟩, ⟨34, "DU/1994/363"⟩, ⟨34, "DU/1998/668"⟩, ⟨34, "DU/2000/700"⟩, ⟨35, "DU/1997/44"⟩, ⟨36, "DU/1997/776"⟩, ⟨36, "DU/1997/1082"⟩, ⟨36, "DU/1998/628"⟩, ⟨36, "DU/1998/668"⟩, ⟨36, "DU/1998/887"⟩, ⟨36, "DU/1998/1019"⟩, ⟨36, "DU/1998/1118"⟩, ⟨36, "DU/1999/486"⟩, ⟨36, "DU/1999/1001"⟩, ⟨36, "DU/1999/1101"⟩, ⟨36, "DU/1999/1280"⟩, ⟨36, "DU/2000/1249"⟩, ⟨36, "DU/2001/459"⟩, ⟨36, "DU/2001/1368"⟩, ⟨36, "DU/2001/1444"⟩, ⟨36, "DU/2001/1792"⟩, ⟨36, "DU/2002/1387"⟩, ⟨36, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/84"⟩, ⟨30, "DU/2002/984"⟩, ⟨31, "DU/2001/388"⟩, ⟨31, "DU/2002/984"⟩, ⟨31, "DU/1985/170"⟩, ⟨32, "DU/1990/385"⟩, ⟨32, "DU/1992/314"⟩, ⟨32, "DU/1994/509"⟩, ⟨32, "DU/1996/34"⟩, ⟨32, "DU/1997/153"⟩, ⟨32, "DU/1997/590"⟩, ⟨32, "DU/1998/310"⟩, ⟨32, "DU/2001/1193"⟩, ⟨32, "DU/2002/1239"⟩, ⟨33, "DU/1996/329"⟩, ⟨33, "DU/1997/153"⟩, ⟨33, "DU/2000/550"⟩, ⟨33, "DU/2002/984"⟩, ⟨34, "DU/2002/984"⟩, ⟨35, "DU/2002/967"⟩, ⟨35, "DU/2002/1361"⟩, ⟨36, "DU/2000/550"⟩, ⟨36, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1683

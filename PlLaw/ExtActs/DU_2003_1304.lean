import PlLaw.Ext

/-! DU/2003/1304: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1304
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1615" => .obowiazujacy
  | "DU/2001/1644" => .obowiazujacy
  | "DU/2001/1794" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/109" => .uchylony
  | "DU/2002/1239" => .uchylony
  | "DU/2002/1267" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2002/1763" => .obowiazujacy
  | "DU/2002/33" => .obowiazujacy
  | "DU/2002/362" => .obowiazujacy
  | "DU/2002/979" => .uchylony
  | "DU/2003/1112" => .uchylony
  | "DU/2003/595" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨164, "DU/1982/19"⟩, ⟨173, "DU/2002/542"⟩, ⟨182, "DU/1989/92"⟩, ⟨197, "DU/1992/254"⟩, ⟨201, "DU/1998/668"⟩, ⟨201, "DU/2000/1268"⟩, ⟨201, "DU/2000/1314"⟩, ⟨201, "DU/2001/924"⟩, ⟨201, "DU/2001/1194"⟩, ⟨201, "DU/2002/33"⟩, ⟨204, "DU/2000/136"⟩, ⟨204, "DU/2000/1041"⟩, ⟨204, "DU/2000/1323"⟩, ⟨204, "DU/2001/1194"⟩, ⟨204, "DU/2001/1802"⟩, ⟨204, "DU/2002/1763"⟩, ⟨210, "DU/2000/239"⟩, ⟨210, "DU/2001/1194"⟩, ⟨210, "DU/2001/1794"⟩, ⟨210, "DU/2002/362"⟩, ⟨210, "DU/2002/1267"⟩, ⟨241, "DU/1999/96"⟩, ⟨241, "DU/2000/136"⟩, ⟨241, "DU/2000/1104"⟩, ⟨241, "DU/2000/1312"⟩, ⟨241, "DU/2001/1194"⟩, ⟨241, "DU/2001/1615"⟩, ⟨241, "DU/2001/1644"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/329"⟩, ⟨164, "DU/2003/1112"⟩, ⟨173, "DU/2002/109"⟩, ⟨173, "DU/1982/228"⟩, ⟨182, "DU/2002/979"⟩, ⟨187, "DU/1990/385"⟩, ⟨191, "DU/1998/414"⟩, ⟨191, "DU/1990/506"⟩, ⟨197, "DU/2002/1440"⟩, ⟨201, "DU/1997/590"⟩, ⟨201, "DU/2002/1239"⟩, ⟨201, "DU/2003/595"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1304

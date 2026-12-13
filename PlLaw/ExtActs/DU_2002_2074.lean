import PlLaw.Ext

/-! DU/2002/2074: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2074
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/200" => .uchylony
  | "DU/1996/2" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1000" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1325" => .uchylony
  | "DU/2001/1791" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1396" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/975" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨20, "DU/1998/1118"⟩, ⟨134, "DU/1997/770"⟩, ⟨134, "DU/1998/668"⟩, ⟨134, "DU/2001/1791"⟩, ⟨137, "DU/1983/173"⟩, ⟨145, "DU/2001/64"⟩, ⟨145, "DU/2002/1387"⟩, ⟨151, "DU/1997/776"⟩, ⟨152, "DU/1997/934"⟩, ⟨155, "DU/1964/93"⟩, ⟨158, "DU/2002/1070"⟩, ⟨158, "DU/2002/1178"⟩, ⟨158, "DU/2002/1208"⟩, ⟨158, "DU/2002/1271"⟩, ⟨158, "DU/1997/939"⟩, ⟨163, "DU/1998/1118"⟩, ⟨169, "DU/1999/636"⟩, ⟨169, "DU/1999/1256"⟩, ⟨169, "DU/2000/633"⟩, ⟨169, "DU/2001/1075"⟩, ⟨169, "DU/2001/1791"⟩, ⟨169, "DU/2002/1673"⟩, ⟨170, "DU/2001/1793"⟩, ⟨171, "DU/2002/1673"⟩, ⟨172, "DU/1974/141"⟩, ⟨196, "DU/2002/1287"⟩, ⟨205, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨134, "DU/1991/200"⟩, ⟨134, "DU/1999/1000"⟩, ⟨134, "DU/1974/157"⟩, ⟨137, "DU/2002/1396"⟩, ⟨145, "DU/1996/2"⟩, ⟨145, "DU/1999/1178"⟩, ⟨145, "DU/2001/1081"⟩, ⟨148, "DU/1997/153"⟩, ⟨158, "DU/2002/665"⟩, ⟨158, "DU/2002/1385"⟩, ⟨170, "DU/2001/1325"⟩, ⟨170, "DU/2002/975"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2074

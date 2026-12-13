import PlLaw.Ext

/-! DU/2003/1956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/19" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1182" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/199" => .obowiazujacy
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/715" => .obowiazujacy
  | "DU/2002/980" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1609" => .obowiazujacy
  | "DU/2003/1651" => .obowiazujacy
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/1956" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2003/498" => .obowiazujacy
  | "DU/2003/660" => .uchylony
  | "DU/2003/774" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨177, "DU/2000/1104"⟩, ⟨177, "DU/2002/1182"⟩, ⟨180, "DU/2001/1509"⟩, ⟨180, "DU/2002/199"⟩, ⟨180, "DU/2002/715"⟩, ⟨180, "DU/2002/1182"⟩, ⟨183, "DU/2002/1287"⟩, ⟨183, "DU/2003/498"⟩, ⟨193, "DU/2003/874"⟩, ⟨193, "DU/2003/1143"⟩, ⟨193, "DU/2003/1176"⟩, ⟨193, "DU/2003/1268"⟩, ⟨193, "DU/2003/1609"⟩, ⟨193, "DU/2003/1864"⟩, ⟨194, "DU/2003/874"⟩, ⟨215, "DU/2002/1146"⟩, ⟨215, "DU/2002/1679"⟩, ⟨215, "DU/2003/844"⟩, ⟨225, "DU/2002/2055"⟩, ⟨225, "DU/2003/774"⟩, ⟨225, "DU/2003/1651"⟩, ⟨230, "DU/1993/646"⟩, ⟨231, "DU/1996/638"⟩, ⟨231, "DU/1998/471"⟩, ⟨231, "DU/2001/1509"⟩, ⟨232, "DU/2000/1104"⟩, ⟨232, "DU/2002/1182"⟩, ⟨232, "DU/2003/1956"⟩, ⟨233, "DU/2001/1509"⟩, ⟨233, "DU/2002/199"⟩, ⟨233, "DU/2002/715"⟩, ⟨233, "DU/2002/1182"⟩, ⟨233, "DU/2003/1956"⟩, ⟨234, "DU/1994/600"⟩, ⟨234, "DU/1996/496"⟩, ⟨234, "DU/1997/770"⟩, ⟨234, "DU/1998/668"⟩, ⟨234, "DU/2000/1228"⟩, ⟨234, "DU/2002/2055"⟩, ⟨234, "DU/2003/1840"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/176"⟩, ⟨173, "DU/1998/651"⟩, ⟨193, "DU/2003/391"⟩, ⟨193, "DU/2003/660"⟩, ⟨215, "DU/2002/980"⟩, ⟨215, "DU/1990/19"⟩, ⟨225, "DU/2002/447"⟩, ⟨225, "DU/2003/424"⟩, ⟨225, "DU/2003/1151"⟩, ⟨225, "DU/1997/754"⟩, ⟨234, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1956

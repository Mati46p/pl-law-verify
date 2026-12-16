import PlLaw.Ext

/-! DU/2006/711: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_711
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/852" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1964/296"⟩, ⟨20, "DU/1966/151"⟩, ⟨40, "DU/1974/141"⟩, ⟨41, "DU/1982/145"⟩, ⟨42, "DU/1985/60"⟩, ⟨46, "DU/1990/179"⟩, ⟨49, "DU/1990/462"⟩, ⟨54, "DU/1991/236"⟩, ⟨55, "DU/1991/350"⟩, ⟨56, "DU/1991/400"⟩, ⟨63, "DU/1994/214"⟩, ⟨67, "DU/1994/36"⟩, ⟨72, "DU/1994/214"⟩, ⟨89, "DU/1994/36"⟩, ⟨99, "DU/1995/433"⟩, ⟨101, "DU/1996/56"⟩, ⟨106, "DU/1997/555"⟩, ⟨109, "DU/1997/602"⟩, ⟨128, "DU/1997/934"⟩, ⟨130, "DU/1997/1080"⟩, ⟨135, "DU/1998/1118"⟩, ⟨145, "DU/1998/1016"⟩, ⟨173, "DU/1999/549"⟩, ⟨178, "DU/1999/1255"⟩, ⟨179, "DU/2000/580"⟩, ⟨188, "DU/2001/1189"⟩, ⟨191, "DU/2001/1353"⟩, ⟨196, "DU/2002/676"⟩, ⟨227, "DU/2002/985"⟩, ⟨230, "DU/2002/1007"⟩, ⟨231, "DU/2002/1112"⟩, ⟨239, "DU/2003/2255"⟩, ⟨244, "DU/2004/2135"⟩, ⟨245, "DU/2005/852"⟩, ⟨329, "DU/1993/34"⟩, ⟨331, "DU/2005/1539"⟩, ⟨333, "DU/1984/24"⟩, ⟨334, "DU/1984/24"⟩, ⟨336, "DU/1984/24"⟩, ⟨338, "DU/2005/1539"⟩, ⟨343, "DU/2005/1539"⟩, ⟨361, "DU/1981/101"⟩, ⟨411, "DU/2002/676"⟩, ⟨412, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/1326"⟩, ⟨232, "DU/2003/1175"⟩, ⟨240, "DU/2004/1001"⟩, ⟨243, "DU/2004/1800"⟩, ⟨246, "DU/2005/1365"⟩, ⟨372, "DU/1999/95"⟩, ⟨386, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_711

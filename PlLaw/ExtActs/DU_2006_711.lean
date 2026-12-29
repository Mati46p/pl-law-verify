import PlLaw.Ext

/-! DU/2006/711: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_711
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/49" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/450" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/852" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/709"⟩, ⟨1, "DU/2006/710"⟩, ⟨4, "DU/2006/709"⟩, ⟨11, "DU/1964/296"⟩, ⟨20, "DU/1966/151"⟩, ⟨40, "DU/1974/141"⟩, ⟨41, "DU/1982/145"⟩, ⟨42, "DU/1985/60"⟩, ⟨46, "DU/1990/179"⟩, ⟨49, "DU/1990/462"⟩, ⟨54, "DU/1991/236"⟩, ⟨55, "DU/1991/350"⟩, ⟨56, "DU/1991/400"⟩, ⟨66, "DU/1992/450"⟩, ⟨67, "DU/1994/36"⟩, ⟨72, "DU/1994/214"⟩, ⟨99, "DU/1995/433"⟩, ⟨100, "DU/1995/702"⟩, ⟨101, "DU/1996/56"⟩, ⟨108, "DU/1997/555"⟩, ⟨111, "DU/1997/602"⟩, ⟨130, "DU/1997/934"⟩, ⟨132, "DU/1997/1080"⟩, ⟨133, "DU/1998/887"⟩, ⟨137, "DU/1998/1118"⟩, ⟨147, "DU/1998/1016"⟩, ⟨170, "DU/1999/548"⟩, ⟨175, "DU/1999/549"⟩, ⟨180, "DU/1999/1255"⟩, ⟨181, "DU/2000/580"⟩, ⟨190, "DU/2001/1189"⟩, ⟨193, "DU/2001/1353"⟩, ⟨198, "DU/2002/676"⟩, ⟨227, "DU/2002/985"⟩, ⟨230, "DU/2002/1007"⟩, ⟨231, "DU/2002/1112"⟩, ⟨239, "DU/2003/2255"⟩, ⟨244, "DU/2004/2135"⟩, ⟨245, "DU/2005/852"⟩, ⟨264, "DU/2006/710"⟩, ⟨310, "DU/2006/709"⟩, ⟨331, "DU/1993/34"⟩, ⟨333, "DU/2005/1539"⟩, ⟨335, "DU/1984/24"⟩, ⟨336, "DU/1984/24"⟩, ⟨338, "DU/1984/24"⟩, ⟨340, "DU/2005/1539"⟩, ⟨345, "DU/2005/1539"⟩, ⟨363, "DU/1981/101"⟩, ⟨397, "DU/1993/34"⟩, ⟨402, "DU/2006/709"⟩, ⟨403, "DU/2006/709"⟩, ⟨406, "DU/1993/34"⟩, ⟨411, "DU/2002/676"⟩, ⟨412, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/1326"⟩, ⟨10, "DU/1962/49"⟩, ⟨27, "DU/1967/220"⟩, ⟨39, "DU/1974/85"⟩, ⟨43, "DU/1985/170"⟩, ⟨65, "DU/1991/442"⟩, ⟨104, "DU/1996/283"⟩, ⟨131, "DU/1997/883"⟩, ⟨150, "DU/1999/95"⟩, ⟨185, "DU/2001/298"⟩, ⟨232, "DU/2003/1175"⟩, ⟨233, "DU/2003/1750"⟩, ⟨240, "DU/2004/1001"⟩, ⟨243, "DU/2004/1800"⟩, ⟨246, "DU/2005/1365"⟩, ⟨309, "DU/2003/1750"⟩, ⟨311, "DU/2003/1326"⟩, ⟨314, "DU/2003/1326"⟩, ⟨327, "DU/2003/1326"⟩, ⟨350, "DU/2003/1326"⟩, ⟨352, "DU/2003/1326"⟩, ⟨353, "DU/2003/1326"⟩, ⟨359, "DU/2003/1326"⟩, ⟨361, "DU/2003/1326"⟩, ⟨362, "DU/2003/1326"⟩, ⟨374, "DU/1999/95"⟩, ⟨386, "DU/2003/1326"⟩, ⟨388, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_711

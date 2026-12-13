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
  | "DU/1997/443" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/428" => .uchylony
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/353" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/388" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/2019" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/2261" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/1712" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2086" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2249" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/2742" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1025" => .uchylony
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/113" => .obowiazujacy
  | "DU/2005/1202" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1496" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/1631" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2005/852" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2006/328" => .obowiazujacy
  | "DU/2006/667" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2006/709"⟩, ⟨2, "DU/2006/710"⟩, ⟨3, "DU/2004/2703"⟩, ⟨5, "DU/2006/709"⟩, ⟨13, "DU/1964/296"⟩, ⟨22, "DU/2006/708"⟩, ⟨22, "DU/1966/151"⟩, ⟨29, "DU/2004/2742"⟩, ⟨29, "DU/2006/708"⟩, ⟨42, "DU/1974/141"⟩, ⟨43, "DU/1982/145"⟩, ⟨44, "DU/1985/60"⟩, ⟨48, "DU/1990/179"⟩, ⟨51, "DU/2006/708"⟩, ⟨51, "DU/1990/462"⟩, ⟨56, "DU/1991/236"⟩, ⟨57, "DU/1991/350"⟩, ⟨58, "DU/2006/708"⟩, ⟨58, "DU/1991/400"⟩, ⟨68, "DU/1992/450"⟩, ⟨69, "DU/1994/36"⟩, ⟨74, "DU/1994/214"⟩, ⟨101, "DU/2005/1110"⟩, ⟨101, "DU/2006/708"⟩, ⟨101, "DU/1995/433"⟩, ⟨102, "DU/2005/113"⟩, ⟨102, "DU/2006/708"⟩, ⟨102, "DU/1995/702"⟩, ⟨103, "DU/1996/56"⟩, ⟨110, "DU/1997/555"⟩, ⟨113, "DU/1997/602"⟩, ⟨132, "DU/2005/1202"⟩, ⟨132, "DU/2005/1538"⟩, ⟨132, "DU/2006/708"⟩, ⟨132, "DU/1997/934"⟩, ⟨134, "DU/1997/1080"⟩, ⟨135, "DU/1998/887"⟩, ⟨139, "DU/1998/1118"⟩, ⟨149, "DU/1998/1016"⟩, ⟨152, "DU/2006/708"⟩, ⟨172, "DU/1999/548"⟩, ⟨172, "DU/2002/676"⟩, ⟨172, "DU/2006/708"⟩, ⟨177, "DU/2004/959"⟩, ⟨177, "DU/2006/708"⟩, ⟨177, "DU/1999/549"⟩, ⟨182, "DU/1999/1255"⟩, ⟨183, "DU/2000/580"⟩, ⟨187, "DU/2004/2135"⟩, ⟨187, "DU/2006/708"⟩, ⟨192, "DU/2001/1189"⟩, ⟨195, "DU/2001/1353"⟩, ⟨200, "DU/2002/676"⟩, ⟨227, "DU/2002/985"⟩, ⟨227, "DU/2002/1271"⟩, ⟨227, "DU/2003/2261"⟩, ⟨230, "DU/2002/1007"⟩, ⟨230, "DU/2002/2019"⟩, ⟨230, "DU/2004/2249"⟩, ⟨230, "DU/2006/708"⟩, ⟨231, "DU/2006/708"⟩, ⟨231, "DU/2002/1112"⟩, ⟨233, "DU/2004/1203"⟩, ⟨233, "DU/2004/2135"⟩, ⟨239, "DU/2003/2255"⟩, ⟨244, "DU/2004/2135"⟩, ⟨245, "DU/2005/852"⟩, ⟨245, "DU/2006/708"⟩, ⟨246, "DU/2006/328"⟩, ⟨246, "DU/2006/708"⟩, ⟨265, "DU/2006/710"⟩, ⟨326, "DU/1993/34"⟩, ⟨328, "DU/2005/1539"⟩, ⟨330, "DU/1984/24"⟩, ⟨331, "DU/1984/24"⟩, ⟨333, "DU/1984/24"⟩, ⟨335, "DU/2005/1539"⟩, ⟨340, "DU/2005/1539"⟩, ⟨370, "DU/2006/709"⟩, ⟨371, "DU/1993/34"⟩, ⟨377, "DU/2006/709"⟩, ⟨379, "DU/2002/676"⟩, ⟨380, "DU/1993/34"⟩, ⟨386, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2003/1326"⟩, ⟨3, "DU/2003/1750"⟩, ⟨3, "DU/2004/177"⟩, ⟨3, "DU/2004/1800"⟩, ⟨12, "DU/2000/353"⟩, ⟨12, "DU/1962/49"⟩, ⟨22, "DU/2005/1954"⟩, ⟨29, "DU/2004/2416"⟩, ⟨29, "DU/2005/1496"⟩, ⟨29, "DU/1967/220"⟩, ⟨41, "DU/2001/960"⟩, ⟨41, "DU/1974/85"⟩, ⟨42, "DU/1998/94"⟩, ⟨43, "DU/2002/1059"⟩, ⟨44, "DU/2004/2086"⟩, ⟨45, "DU/2001/388"⟩, ⟨45, "DU/1985/170"⟩, ⟨48, "DU/2002/58"⟩, ⟨51, "DU/2005/1997"⟩, ⟨57, "DU/2000/176"⟩, ⟨58, "DU/2006/667"⟩, ⟨67, "DU/2004/65"⟩, ⟨67, "DU/1991/442"⟩, ⟨69, "DU/2004/66"⟩, ⟨74, "DU/2004/67"⟩, ⟨101, "DU/2005/398"⟩, ⟨102, "DU/2004/2681"⟩, ⟨106, "DU/2002/1761"⟩, ⟨106, "DU/1996/283"⟩, ⟨109, "DU/1999/428"⟩, ⟨109, "DU/1997/443"⟩, ⟨113, "DU/2005/908"⟩, ⟨132, "DU/2004/1667"⟩, ⟨133, "DU/2002/926"⟩, ⟨133, "DU/1997/883"⟩, ⟨139, "DU/2004/353"⟩, ⟨152, "DU/2005/1631"⟩, ⟨152, "DU/1999/95"⟩, ⟨172, "DU/2001/298"⟩, ⟨177, "DU/2004/525"⟩, ⟨184, "DU/2003/1505"⟩, ⟨187, "DU/2004/1712"⟩, ⟨187, "DU/2001/298"⟩, ⟨231, "DU/2006/696"⟩, ⟨232, "DU/2003/1175"⟩, ⟨233, "DU/2003/1750"⟩, ⟨233, "DU/2005/1025"⟩, ⟨240, "DU/2004/1001"⟩, ⟨243, "DU/2004/1800"⟩, ⟨246, "DU/2005/1365"⟩, ⟨307, "DU/2003/1326"⟩, ⟨309, "DU/2003/1326"⟩, ⟨322, "DU/2003/1326"⟩, ⟨326, "DU/2004/2531"⟩, ⟨345, "DU/2003/1326"⟩, ⟨347, "DU/2003/1326"⟩, ⟨348, "DU/2003/1326"⟩, ⟨360, "DU/2003/1326"⟩, ⟨362, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_711

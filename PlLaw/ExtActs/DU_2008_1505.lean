import PlLaw.Ext

/-! DU/2008/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/777" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1379" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2002/926" => .uchylony
  | "DU/2003/1117" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1711" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2441" => .uchylony
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/1577" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/673" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2006/851" => .uchylony
  | "DU/2007/115" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/1381" => .obowiazujacy
  | "DU/2007/1655" => .uchylony
  | "DU/2007/1700" => .uchylony
  | "DU/2007/1701" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/275" => .uchylony
  | "DU/2007/276" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/425" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/473" => .uchylony
  | "DU/2007/594" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2007/793" => .obowiazujacy
  | "DU/2007/842" => .uchylony
  | "DU/2007/847" => .obowiazujacy
  | "DU/2007/874" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1237" => .obowiazujacy
  | "DU/2008/1288" => .uchylony
  | "DU/2008/1308" => .obowiazujacy
  | "DU/2008/1315" => .obowiazujacy
  | "DU/2008/1367" => .obowiazujacy
  | "DU/2008/1391" => .obowiazujacy
  | "DU/2008/1420" => .uchylony
  | "DU/2008/1463" => .obowiazujacy
  | "DU/2008/1486" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/1502" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/291" => .uchylony
  | "DU/2008/411" => .obowiazujacy
  | "DU/2008/416" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2008/732" => .obowiazujacy
  | "DU/2008/849" => .uchylony
  | "DU/2008/892" => .uchylony
  | "DU/2008/916" => .obowiazujacy
  | "DU/2008/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨35, "DU/1974/141"⟩, ⟨82, "DU/1996/492"⟩, ⟨155, "DU/2008/1058"⟩, ⟨179, "DU/2008/1308"⟩, ⟨210, "DU/1964/93"⟩, ⟨218, "DU/1982/214"⟩, ⟨359, "DU/1964/93"⟩, ⟨525, "DU/2006/1592"⟩, ⟨535, "DU/2006/1592"⟩, ⟨543, "DU/2006/1592"⟩, ⟨546, "DU/1974/141"⟩, ⟨591, "DU/1982/19"⟩, ⟨711, "DU/1964/296"⟩, ⟨731, "DU/1981/101"⟩, ⟨732, "DU/1982/19"⟩, ⟨733, "DU/1982/214"⟩, ⟨736, "DU/2007/793"⟩, ⟨736, "DU/2007/1238"⟩, ⟨736, "DU/1982/230"⟩, ⟨739, "DU/1983/173"⟩, ⟨742, "DU/1985/49"⟩, ⟨746, "DU/1985/60"⟩, ⟨749, "DU/2007/125"⟩, ⟨749, "DU/2008/1237"⟩, ⟨749, "DU/1989/163"⟩, ⟨750, "DU/1990/462"⟩, ⟨751, "DU/2008/411"⟩, ⟨751, "DU/2008/416"⟩, ⟨751, "DU/2008/1112"⟩, ⟨751, "DU/1991/24"⟩, ⟨752, "DU/1991/75"⟩, ⟨755, "DU/1991/335"⟩, ⟨759, "DU/1991/464"⟩, ⟨765, "DU/1994/414"⟩, ⟨770, "DU/2008/1315"⟩, ⟨770, "DU/2008/1502"⟩, ⟨770, "DU/1995/59"⟩, ⟨775, "DU/1995/433"⟩, ⟨782, "DU/1995/439"⟩, ⟨787, "DU/1996/492"⟩, ⟨796, "DU/1996/777"⟩, ⟨797, "DU/1997/348"⟩, ⟨802, "DU/2008/1463"⟩, ⟨802, "DU/1997/776"⟩, ⟨807, "DU/1997/943"⟩, ⟨808, "DU/1998/887"⟩, ⟨811, "DU/1999/689"⟩, ⟨818, "DU/1999/1255"⟩, ⟨827, "DU/2001/508"⟩, ⟨832, "DU/2008/730"⟩, ⟨832, "DU/2008/732"⟩, ⟨832, "DU/2000/1158"⟩, ⟨837, "DU/2008/583"⟩, ⟨837, "DU/2001/18"⟩, ⟨840, "DU/2000/1321"⟩, ⟨845, "DU/2001/44"⟩, ⟨851, "DU/2001/627"⟩, ⟨854, "DU/2001/636"⟩, ⟨876, "DU/2007/1238"⟩, ⟨876, "DU/2007/1381"⟩, ⟨876, "DU/2008/1391"⟩, ⟨876, "DU/2001/1371"⟩, ⟨881, "DU/2001/1381"⟩, ⟨882, "DU/2002/1112"⟩, ⟨883, "DU/2002/1360"⟩, ⟨886, "DU/2002/1386"⟩, ⟨886, "DU/2004/2703"⟩, ⟨886, "DU/2005/1110"⟩, ⟨887, "DU/2003/789"⟩, ⟨900, "DU/2008/1058"⟩, ⟨903, "DU/2008/916"⟩, ⟨903, "DU/2008/1201"⟩, ⟨903, "DU/2004/287"⟩, ⟨907, "DU/2004/386"⟩, ⟨913, "DU/2008/1367"⟩, ⟨913, "DU/2008/1486"⟩, ⟨913, "DU/2004/2135"⟩, ⟨920, "DU/2004/2507"⟩, ⟨920, "DU/2006/1832"⟩, ⟨920, "DU/2007/427"⟩, ⟨920, "DU/2007/847"⟩, ⟨935, "DU/2007/331"⟩, ⟨940, "DU/2008/634"⟩, ⟨941, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/2003/199"⟩, ⟨83, "DU/2002/926"⟩, ⟨83, "DU/1997/883"⟩, ⟨90, "DU/2005/2104"⟩, ⟨155, "DU/2007/1655"⟩, ⟨155, "DU/2008/1420"⟩, ⟨155, "DU/2004/177"⟩, ⟨156, "DU/2001/872"⟩, ⟨156, "DU/1998/577"⟩, ⟨179, "DU/2008/892"⟩, ⟨179, "DU/2008/1288"⟩, ⟨179, "DU/2003/1750"⟩, ⟨218, "DU/2001/953"⟩, ⟨525, "DU/2007/425"⟩, ⟨591, "DU/2006/674"⟩, ⟨732, "DU/2006/674"⟩, ⟨733, "DU/2001/953"⟩, ⟨736, "DU/2007/473"⟩, ⟨739, "DU/2006/673"⟩, ⟨742, "DU/2006/851"⟩, ⟨746, "DU/2007/115"⟩, ⟨749, "DU/2005/2027"⟩, ⟨749, "DU/2006/1217"⟩, ⟨750, "DU/2005/1997"⟩, ⟨751, "DU/2008/291"⟩, ⟨752, "DU/2002/371"⟩, ⟨755, "DU/2007/287"⟩, ⟨758, "DU/2004/65"⟩, ⟨758, "DU/1991/442"⟩, ⟨759, "DU/2007/1700"⟩, ⟨760, "DU/2005/1947"⟩, ⟨760, "DU/1994/96"⟩, ⟨765, "DU/2006/1118"⟩, ⟨770, "DU/2007/1701"⟩, ⟨775, "DU/2005/398"⟩, ⟨783, "DU/2007/594"⟩, ⟨783, "DU/1996/404"⟩, ⟨786, "DU/2004/1711"⟩, ⟨786, "DU/1996/405"⟩, ⟨787, "DU/2003/199"⟩, ⟨796, "DU/2001/1403"⟩, ⟨796, "DU/2006/1217"⟩, ⟨797, "DU/2006/625"⟩, ⟨802, "DU/2008/92"⟩, ⟨807, "DU/2007/437"⟩, ⟨808, "DU/2007/74"⟩, ⟨827, "DU/2003/1117"⟩, ⟨832, "DU/2007/275"⟩, ⟨837, "DU/2007/276"⟩, ⟨845, "DU/2005/1577"⟩, ⟨848, "DU/2001/84"⟩, ⟨851, "DU/2008/150"⟩, ⟨854, "DU/2004/2441"⟩, ⟨858, "DU/2005/2019"⟩, ⟨858, "DU/2001/1229"⟩, ⟨861, "DU/2001/1379"⟩, ⟨867, "DU/2001/1403"⟩, ⟨876, "DU/2007/874"⟩, ⟨881, "DU/2008/271"⟩, ⟨882, "DU/2006/696"⟩, ⟨883, "DU/2004/2087"⟩, ⟨886, "DU/2006/1217"⟩, ⟨887, "DU/2007/94"⟩, ⟨891, "DU/2006/1694"⟩, ⟨891, "DU/2003/1175"⟩, ⟨894, "DU/2008/849"⟩, ⟨894, "DU/2004/94"⟩, ⟨900, "DU/2007/1655"⟩, ⟨900, "DU/2008/1420"⟩, ⟨900, "DU/2004/177"⟩, ⟨903, "DU/2007/842"⟩, ⟨907, "DU/2007/1702"⟩, ⟨910, "DU/2004/1800"⟩, ⟨913, "DU/2008/1027"⟩, ⟨923, "DU/2005/2104"⟩, ⟨930, "DU/2005/1417"⟩, ⟨991, "DU/2001/1403"⟩, ⟨992, "DU/2001/1403"⟩, ⟨1046, "DU/2006/1217"⟩, ⟨1047, "DU/2006/1218"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1505

import PlLaw.Ext

/-! DU/2009/1241: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1241
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/90" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/577" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2002/109" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/981" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1323" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1266" => .uchylony
  | "DU/2004/1267" => .uchylony
  | "DU/2004/1641" => .uchylony
  | "DU/2004/1711" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2571" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2005/550" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1537" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | "DU/2006/551" => .obowiazujacy
  | "DU/2006/631" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/851" => .uchylony
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2007/1676" => .uchylony
  | "DU/2007/1700" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/271" => .uchylony
  | "DU/2007/275" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/449" => .uchylony
  | "DU/2007/594" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2007/765" => .uchylony
  | "DU/2007/789" => .uchylony
  | "DU/2007/842" => .uchylony
  | "DU/2007/89" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1349" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/1654" => .obowiazujacy
  | "DU/2008/539" => .uchylony
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/728" => .uchylony
  | "DU/2008/730" => .obowiazujacy
  | "DU/2008/732" => .obowiazujacy
  | "DU/2008/817" => .obowiazujacy
  | "DU/2008/92" => .uchylony
  | "DU/2009/101" => .uchylony
  | "DU/2009/1035" => .uchylony
  | "DU/2009/1220" => .uchylony
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/420" => .uchylony
  | "DU/2009/570" => .uchylony
  | "DU/2009/619" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | "DU/2009/964" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2009/1240"⟩, ⟨5, "DU/1966/151"⟩, ⟨9, "DU/1974/141"⟩, ⟨10, "DU/1981/122"⟩, ⟨14, "DU/1985/49"⟩, ⟨15, "DU/1985/90"⟩, ⟨18, "DU/1989/163"⟩, ⟨25, "DU/1990/95"⟩, ⟨35, "DU/1990/179"⟩, ⟨40, "DU/1990/462"⟩, ⟨45, "DU/1991/350"⟩, ⟨47, "DU/2009/964"⟩, ⟨59, "DU/1991/425"⟩, ⟨66, "DU/1991/444"⟩, ⟨67, "DU/1991/464"⟩, ⟨70, "DU/1992/86"⟩, ⟨83, "DU/1992/428"⟩, ⟨94, "DU/1994/83"⟩, ⟨95, "DU/1994/163"⟩, ⟨96, "DU/1994/591"⟩, ⟨97, "DU/1994/627"⟩, ⟨103, "DU/1995/78"⟩, ⟨116, "DU/2004/2703"⟩, ⟨116, "DU/2005/1538"⟩, ⟨120, "DU/1996/492"⟩, ⟨123, "DU/1996/561"⟩, ⟨127, "DU/1997/43"⟩, ⟨136, "DU/1997/769"⟩, ⟨137, "DU/2008/1651"⟩, ⟨137, "DU/2009/157"⟩, ⟨137, "DU/2009/453"⟩, ⟨137, "DU/1997/753"⟩, ⟨140, "DU/1997/776"⟩, ⟨193, "DU/1997/777"⟩, ⟨194, "DU/2005/1539"⟩, ⟨194, "DU/2006/1119"⟩, ⟨194, "DU/1997/940"⟩, ⟨195, "DU/1997/926"⟩, ⟨196, "DU/1997/943"⟩, ⟨197, "DU/1997/1080"⟩, ⟨198, "DU/1998/576"⟩, ⟨207, "DU/1998/578"⟩, ⟨217, "DU/1998/887"⟩, ⟨218, "DU/1998/930"⟩, ⟨220, "DU/1999/930"⟩, ⟨221, "DU/1999/1255"⟩, ⟨230, "DU/2000/306"⟩, ⟨243, "DU/2009/206"⟩, ⟨243, "DU/2000/718"⟩, ⟨245, "DU/2001/1070"⟩, ⟨247, "DU/2001/1353"⟩, ⟨248, "DU/2002/676"⟩, ⟨250, "DU/2003/789"⟩, ⟨253, "DU/2003/873"⟩, ⟨257, "DU/2004/959"⟩, ⟨258, "DU/2003/1143"⟩, ⟨270, "DU/2004/287"⟩, ⟨272, "DU/2004/593"⟩, ⟨273, "DU/2004/880"⟩, ⟨274, "DU/2004/2135"⟩, ⟨275, "DU/2005/114"⟩, ⟨275, "DU/2006/551"⟩, ⟨285, "DU/2005/141"⟩, ⟨285, "DU/2005/550"⟩, ⟨285, "DU/2009/206"⟩, ⟨290, "DU/2005/565"⟩, ⟨290, "DU/2006/65"⟩, ⟨290, "DU/2006/501"⟩, ⟨290, "DU/2008/817"⟩, ⟨295, "DU/2006/708"⟩, ⟨298, "DU/2006/1121"⟩, ⟨298, "DU/2008/1654"⟩, ⟨298, "DU/2009/33"⟩, ⟨311, "DU/2006/1381"⟩, ⟨311, "DU/2008/304"⟩, ⟨311, "DU/2008/1349"⟩, ⟨314, "DU/2006/1537"⟩, ⟨315, "DU/2006/1658"⟩, ⟨316, "DU/2007/331"⟩, ⟨318, "DU/2007/1031"⟩, ⟨319, "DU/2008/1227"⟩, ⟨319, "DU/2008/1505"⟩, ⟨319, "DU/2009/340"⟩, ⟨319, "DU/2009/700"⟩, ⟨320, "DU/2008/1458"⟩, ⟨323, "DU/2008/1459"⟩, ⟨324, "DU/2008/1505"⟩, ⟨330, "DU/2009/308"⟩, ⟨334, "DU/2009/619"⟩, ⟨368, "DU/1989/163"⟩, ⟨369, "DU/1995/78"⟩, ⟨373, "DU/1997/776"⟩, ⟨374, "DU/2006/1121"⟩, ⟨374, "DU/2008/1654"⟩, ⟨374, "DU/2009/33"⟩, ⟨378, "DU/1991/464"⟩, ⟨379, "DU/1995/433"⟩, ⟨381, "DU/2008/1505"⟩, ⟨382, "DU/2008/730"⟩, ⟨382, "DU/2008/732"⟩, ⟨382, "DU/2008/1505"⟩, ⟨382, "DU/2000/1158"⟩, ⟨383, "DU/2004/386"⟩, ⟨384, "DU/2008/634"⟩, ⟨384, "DU/2008/1505"⟩, ⟨384, "DU/2009/961"⟩, ⟨403, "DU/2006/1658"⟩, ⟨413, "DU/1997/776"⟩, ⟨428, "DU/1974/141"⟩, ⟨442, "DU/1974/141"⟩, ⟨446, "DU/2008/1505"⟩, ⟨447, "DU/1974/141"⟩, ⟨452, "DU/2009/619"⟩, ⟨452, "DU/2006/1658"⟩, ⟨470, "DU/2004/1206"⟩, ⟨477, "DU/2003/594"⟩, ⟨477, "DU/2003/874"⟩, ⟨483, "DU/2006/1832"⟩, ⟨483, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2005/1954"⟩, ⟨9, "DU/1998/94"⟩, ⟨10, "DU/2002/981"⟩, ⟨11, "DU/2002/109"⟩, ⟨11, "DU/1982/228"⟩, ⟨14, "DU/2006/851"⟩, ⟨18, "DU/2005/2027"⟩, ⟨25, "DU/2001/1591"⟩, ⟨35, "DU/2007/277"⟩, ⟨40, "DU/2005/1997"⟩, ⟨45, "DU/2000/176"⟩, ⟨50, "DU/2007/89"⟩, ⟨50, "DU/1991/408"⟩, ⟨59, "DU/2004/2572"⟩, ⟨66, "DU/2005/435"⟩, ⟨67, "DU/2007/1700"⟩, ⟨70, "DU/2000/654"⟩, ⟨83, "DU/2001/577"⟩, ⟨94, "DU/2006/631"⟩, ⟨95, "DU/1996/335"⟩, ⟨96, "DU/2009/1223"⟩, ⟨97, "DU/2004/2571"⟩, ⟨103, "DU/2004/1266"⟩, ⟨115, "DU/2001/1300"⟩, ⟨115, "DU/1995/420"⟩, ⟨116, "DU/2004/1267"⟩, ⟨116, "DU/2005/2104"⟩, ⟨117, "DU/1996/493"⟩, ⟨120, "DU/2003/199"⟩, ⟨123, "DU/2002/1397"⟩, ⟨131, "DU/1997/469"⟩, ⟨136, "DU/2007/1186"⟩, ⟨137, "DU/2007/1676"⟩, ⟨140, "DU/2008/92"⟩, ⟨194, "DU/2003/919"⟩, ⟨194, "DU/2005/2104"⟩, ⟨195, "DU/2005/60"⟩, ⟨196, "DU/2007/437"⟩, ⟨198, "DU/2001/1590"⟩, ⟨207, "DU/2001/1592"⟩, ⟨217, "DU/2007/74"⟩, ⟨219, "DU/2004/1641"⟩, ⟨219, "DU/1999/802"⟩, ⟨220, "DU/2007/765"⟩, ⟨243, "DU/2007/449"⟩, ⟨244, "DU/2009/570"⟩, ⟨244, "DU/2001/804"⟩, ⟨246, "DU/2001/1082"⟩, ⟨249, "DU/2002/2052"⟩, ⟨250, "DU/2007/94"⟩, ⟨257, "DU/2003/1323"⟩, ⟨257, "DU/2004/177"⟩, ⟨257, "DU/2004/1808"⟩, ⟨264, "DU/2007/271"⟩, ⟨264, "DU/2003/1299"⟩, ⟨265, "DU/2008/539"⟩, ⟨265, "DU/2003/1966"⟩, ⟨270, "DU/2007/842"⟩, ⟨271, "DU/2007/1655"⟩, ⟨271, "DU/2004/177"⟩, ⟨272, "DU/2008/728"⟩, ⟨273, "DU/2009/1220"⟩, ⟨274, "DU/2008/1027"⟩, ⟨275, "DU/2005/2104"⟩, ⟨275, "DU/2009/101"⟩, ⟨294, "DU/2005/1365"⟩, ⟨298, "DU/2009/1035"⟩, ⟨315, "DU/2009/712"⟩, ⟨317, "DU/2007/789"⟩, ⟨329, "DU/2009/101"⟩, ⟨333, "DU/2009/420"⟩, ⟨336, "DU/2005/2104"⟩, ⟨368, "DU/2005/2027"⟩, ⟨369, "DU/2004/1266"⟩, ⟨373, "DU/2008/92"⟩, ⟨374, "DU/2009/1035"⟩, ⟨378, "DU/2007/1700"⟩, ⟨379, "DU/2005/398"⟩, ⟨380, "DU/2004/1711"⟩, ⟨380, "DU/1996/405"⟩, ⟨381, "DU/2007/594"⟩, ⟨381, "DU/1996/404"⟩, ⟨382, "DU/2007/275"⟩, ⟨383, "DU/2007/1702"⟩, ⟨385, "DU/2007/789"⟩, ⟨403, "DU/2009/712"⟩, ⟨413, "DU/2008/92"⟩, ⟨428, "DU/1998/94"⟩, ⟨477, "DU/2003/148"⟩, ⟨477, "DU/2003/391"⟩, ⟨477, "DU/1998/1014"⟩, ⟨499, "DU/1998/1014"⟩, ⟨500, "DU/1993/344"⟩, ⟨500, "DU/1991/18"⟩, ⟨500, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1241

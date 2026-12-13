import PlLaw.Ext

/-! DU/2004/2135: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2135
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1230" => .uchylony
  | "DU/2002/1231" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/204" => .uchylony
  | "DU/2002/205" => .uchylony
  | "DU/2002/2073" => .uchylony
  | "DU/2002/371" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/655" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2002/85" => .uchylony
  | "DU/2002/87" => .uchylony
  | "DU/2002/88" => .uchylony
  | "DU/2002/926" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1609" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/198" => .uchylony
  | "DU/2003/2199" => .uchylony
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/658" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1202" => .obowiazujacy
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1551" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/1842" => .obowiazujacy
  | "DU/2004/20" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | "DU/2004/285" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/444" => .obowiazujacy
  | "DU/2004/531" => .uchylony
  | "DU/2004/533" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/873" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2004/593"⟩, ⟨21, "DU/1998/887"⟩, ⟨22, "DU/1991/24"⟩, ⟨39, "DU/1974/117"⟩, ⟨41, "DU/2002/1515"⟩, ⟨41, "DU/2003/658"⟩, ⟨41, "DU/2004/444"⟩, ⟨41, "DU/1991/75"⟩, ⟨42, "DU/2003/873"⟩, ⟨42, "DU/2004/593"⟩, ⟨42, "DU/2004/1203"⟩, ⟨43, "DU/2001/1381"⟩, ⟨51, "DU/2002/1679"⟩, ⟨53, "DU/1997/776"⟩, ⟨54, "DU/2003/1864"⟩, ⟨54, "DU/2004/959"⟩, ⟨56, "DU/2001/539"⟩, ⟨56, "DU/2003/2273"⟩, ⟨56, "DU/2004/873"⟩, ⟨56, "DU/2004/386"⟩, ⟨56, "DU/2004/1551"⟩, ⟨56, "DU/2004/1709"⟩, ⟨57, "DU/1998/887"⟩, ⟨58, "DU/1991/75"⟩, ⟨60, "DU/1998/887"⟩, ⟨85, "DU/1998/887"⟩, ⟨86, "DU/1991/24"⟩, ⟨87, "DU/2003/873"⟩, ⟨100, "DU/2004/593"⟩, ⟨136, "DU/1997/557"⟩, ⟨137, "DU/1982/230"⟩, ⟨138, "DU/2003/1143"⟩, ⟨139, "DU/1994/535"⟩, ⟨140, "DU/2004/959"⟩, ⟨140, "DU/2004/1842"⟩, ⟨143, "DU/2003/920"⟩, ⟨286, "DU/1990/462"⟩, ⟨318, "DU/2001/1381"⟩, ⟨349, "DU/2002/1204"⟩, ⟨349, "DU/2004/959"⟩, ⟨372, "DU/1998/1117"⟩, ⟨386, "DU/1974/117"⟩, ⟨387, "DU/1974/117"⟩, ⟨418, "DU/1964/93"⟩, ⟨482, "DU/2004/593"⟩, ⟨483, "DU/2004/593"⟩, ⟨528, "DU/2002/1271"⟩, ⟨528, "DU/2004/285"⟩, ⟨589, "DU/1964/93"⟩, ⟨670, "DU/2003/1268"⟩, ⟨670, "DU/2004/959"⟩, ⟨670, "DU/2004/1252"⟩, ⟨738, "DU/1991/24"⟩, ⟨742, "DU/1991/24"⟩, ⟨748, "DU/1998/887"⟩, ⟨795, "DU/1991/350"⟩, ⟨797, "DU/1991/350"⟩, ⟨800, "DU/1991/350"⟩, ⟨801, "DU/1991/350"⟩, ⟨862, "DU/1998/887"⟩, ⟨891, "DU/1991/350"⟩, ⟨892, "DU/1998/930"⟩, ⟨915, "DU/2004/593"⟩, ⟨963, "DU/2004/870"⟩, ⟨963, "DU/2004/959"⟩, ⟨1025, "DU/1974/141"⟩, ⟨1157, "DU/1974/141"⟩, ⟨1179, "DU/2004/593"⟩, ⟨1288, "DU/1994/591"⟩, ⟨1290, "DU/1994/591"⟩, ⟨1461, "DU/1964/93"⟩, ⟨1502, "DU/1974/141"⟩, ⟨1509, "DU/1964/93"⟩, ⟨1560, "DU/2004/870"⟩, ⟨1560, "DU/2004/959"⟩, ⟨1597, "DU/1960/168"⟩, ⟨1600, "DU/1960/168"⟩, ⟨1611, "DU/1964/93"⟩, ⟨1613, "DU/1964/93"⟩, ⟨1698, "DU/1950/336"⟩, ⟨1699, "DU/1964/296"⟩, ⟨1705, "DU/1974/117"⟩, ⟨1706, "DU/1981/101"⟩, ⟨1707, "DU/1990/179"⟩, ⟨1708, "DU/1990/462"⟩, ⟨1711, "DU/1991/350"⟩, ⟨1713, "DU/2004/2135"⟩, ⟨1714, "DU/2002/1271"⟩, ⟨1714, "DU/2003/516"⟩, ⟨1714, "DU/2003/1609"⟩, ⟨1714, "DU/1991/400"⟩, ⟨1719, "DU/1992/86"⟩, ⟨1721, "DU/2004/2135"⟩, ⟨1722, "DU/2004/1202"⟩, ⟨1722, "DU/1996/350"⟩, ⟨1723, "DU/1997/152"⟩, ⟨1726, "DU/1997/557"⟩, ⟨1727, "DU/2004/959"⟩, ⟨1727, "DU/2004/1252"⟩, ⟨1727, "DU/1997/628"⟩, ⟨1728, "DU/1998/887"⟩, ⟨1731, "DU/1998/930"⟩, ⟨1733, "DU/2004/2135"⟩, ⟨1734, "DU/2004/2135"⟩, ⟨1738, "DU/2004/2135"⟩, ⟨1744, "DU/1998/1117"⟩, ⟨1745, "DU/1998/1118"⟩, ⟨1747, "DU/2002/1204"⟩, ⟨1747, "DU/2004/959"⟩, ⟨1760, "DU/2001/1381"⟩, ⟨1768, "DU/2002/1673"⟩, ⟨1769, "DU/2002/1674"⟩, ⟨1770, "DU/2003/920"⟩, ⟨1773, "DU/2003/535"⟩, ⟨1774, "DU/2003/873"⟩, ⟨1774, "DU/2004/593"⟩, ⟨1774, "DU/2004/1203"⟩, ⟨1775, "DU/2003/1176"⟩, ⟨1775, "DU/2004/959"⟩, ⟨1778, "DU/2004/1203"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2004/1001"⟩, ⟨22, "DU/1998/25"⟩, ⟨39, "DU/2002/87"⟩, ⟨41, "DU/2002/371"⟩, ⟨43, "DU/2004/533"⟩, ⟨54, "DU/2001/954"⟩, ⟨54, "DU/2002/655"⟩, ⟨69, "DU/2001/1207"⟩, ⟨82, "DU/1991/408"⟩, ⟨137, "DU/2002/1231"⟩, ⟨138, "DU/2003/198"⟩, ⟨138, "DU/1997/468"⟩, ⟨140, "DU/2003/1175"⟩, ⟨141, "DU/2001/1384"⟩, ⟨142, "DU/2001/1207"⟩, ⟨143, "DU/2002/2073"⟩, ⟨286, "DU/2002/205"⟩, ⟨286, "DU/2002/1399"⟩, ⟨286, "DU/1967/220"⟩, ⟨288, "DU/1967/220"⟩, ⟨289, "DU/1967/220"⟩, ⟨291, "DU/1967/220"⟩, ⟨318, "DU/2004/533"⟩, ⟨349, "DU/2001/1050"⟩, ⟨349, "DU/2003/1302"⟩, ⟨528, "DU/2002/926"⟩, ⟨528, "DU/2004/219"⟩, ⟨528, "DU/1997/883"⟩, ⟨581, "DU/1967/220"⟩, ⟨617, "DU/2003/514"⟩, ⟨617, "DU/1995/1"⟩, ⟨795, "DU/2000/176"⟩, ⟨815, "DU/2002/85"⟩, ⟨815, "DU/1994/1"⟩, ⟨839, "DU/1995/1"⟩, ⟨963, "DU/2003/1151"⟩, ⟨1056, "DU/2003/1151"⟩, ⟨1092, "DU/2003/1151"⟩, ⟨1172, "DU/2003/1151"⟩, ⟨1196, "DU/2003/1151"⟩, ⟨1288, "DU/2002/694"⟩, ⟨1560, "DU/2003/1151"⟩, ⟨1698, "DU/2004/531"⟩, ⟨1700, "DU/2002/88"⟩, ⟨1700, "DU/1967/110"⟩, ⟨1701, "DU/2002/205"⟩, ⟨1701, "DU/1967/220"⟩, ⟨1705, "DU/2002/87"⟩, ⟨1707, "DU/2002/58"⟩, ⟨1708, "DU/2002/1399"⟩, ⟨1711, "DU/2000/176"⟩, ⟨1714, "DU/2002/1230"⟩, ⟨1715, "DU/1991/408"⟩, ⟨1719, "DU/2000/654"⟩, ⟨1722, "DU/2003/2199"⟩, ⟨1723, "DU/2002/204"⟩, ⟨1727, "DU/2004/20"⟩, ⟨1739, "DU/2003/148"⟩, ⟨1739, "DU/1998/1014"⟩, ⟨1745, "DU/2004/353"⟩, ⟨1746, "DU/2004/1712"⟩, ⟨1746, "DU/2001/298"⟩, ⟨1747, "DU/2001/1050"⟩, ⟨1747, "DU/2003/1302"⟩, ⟨1755, "DU/2001/1207"⟩, ⟨1760, "DU/2004/533"⟩, ⟨1763, "DU/2001/1384"⟩, ⟨1770, "DU/2002/2073"⟩, ⟨1775, "DU/2004/1808"⟩, ⟨1778, "DU/2003/1750"⟩, ⟨1787, "DU/2003/391"⟩, ⟨1840, "DU/2003/391"⟩, ⟨1846, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2135

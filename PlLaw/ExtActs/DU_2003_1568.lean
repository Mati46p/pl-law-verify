import PlLaw.Ext

/-! DU/2003/1568: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1568
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/265" => .uchylony
  | "DU/1933/62" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1949/180" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1962/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1976/190" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/203" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1993/431" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/89" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1150" => .uchylony
  | "DU/2000/1086" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/295" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1192" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/123" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1440" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/875" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/1688" => .obowiazujacy
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/1957" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1039" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1190" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/1325" => .obowiazujacy
  | "DU/2003/15" => .obowiazujacy
  | "DU/2003/1548" => .uchylony
  | "DU/2003/392" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/720" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨50, "DU/1997/539"⟩, ⟨50, "DU/1998/668"⟩, ⟨50, "DU/2001/1440"⟩, ⟨102, "DU/1976/190"⟩, ⟨116, "DU/2001/627"⟩, ⟨116, "DU/2002/676"⟩, ⟨116, "DU/2002/1271"⟩, ⟨116, "DU/2002/1957"⟩, ⟨116, "DU/2003/392"⟩, ⟨116, "DU/2003/717"⟩, ⟨164, "DU/1964/93"⟩, ⟨168, "DU/1964/93"⟩, ⟨188, "DU/1964/93"⟩, ⟨403, "DU/1964/93"⟩, ⟨652, "DU/2000/1268"⟩, ⟨652, "DU/2003/717"⟩, ⟨652, "DU/1959/62"⟩, ⟨653, "DU/1997/926"⟩, ⟨653, "DU/2000/1268"⟩, ⟨653, "DU/2001/64"⟩, ⟨653, "DU/2002/1681"⟩, ⟨653, "DU/1983/207"⟩, ⟨654, "DU/1997/769"⟩, ⟨654, "DU/2000/1268"⟩, ⟨654, "DU/1984/97"⟩, ⟨655, "DU/1994/3"⟩, ⟨655, "DU/1996/409"⟩, ⟨655, "DU/1997/272"⟩, ⟨655, "DU/1997/926"⟩, ⟨655, "DU/1998/681"⟩, ⟨655, "DU/2001/875"⟩, ⟨655, "DU/2002/1680"⟩, ⟨655, "DU/2003/1039"⟩, ⟨655, "DU/1984/268"⟩, ⟨656, "DU/2000/1268"⟩, ⟨656, "DU/2001/1189"⟩, ⟨656, "DU/1989/163"⟩, ⟨659, "DU/2002/220"⟩, ⟨659, "DU/2002/558"⟩, ⟨659, "DU/2002/1271"⟩, ⟨659, "DU/2002/1806"⟩, ⟨659, "DU/2003/717"⟩, ⟨659, "DU/1990/95"⟩, ⟨660, "DU/2000/958"⟩, ⟨660, "DU/2000/1268"⟩, ⟨660, "DU/2001/1189"⟩, ⟨660, "DU/2001/1623"⟩, ⟨660, "DU/2002/253"⟩, ⟨660, "DU/2002/1682"⟩, ⟨660, "DU/2003/717"⟩, ⟨660, "DU/1991/444"⟩, ⟨663, "DU/2001/1085"⟩, ⟨663, "DU/2001/1189"⟩, ⟨663, "DU/2001/1623"⟩, ⟨663, "DU/2002/1112"⟩, ⟨663, "DU/2003/717"⟩, ⟨666, "DU/2002/364"⟩, ⟨666, "DU/2003/874"⟩, ⟨666, "DU/1991/493"⟩, ⟨674, "DU/2002/253"⟩, ⟨674, "DU/2003/721"⟩, ⟨674, "DU/2003/1325"⟩, ⟨674, "DU/1994/627"⟩, ⟨677, "DU/1995/78"⟩, ⟨677, "DU/1997/370"⟩, ⟨677, "DU/1997/505"⟩, ⟨677, "DU/1997/1079"⟩, ⟨677, "DU/1998/668"⟩, ⟨677, "DU/2000/136"⟩, ⟨677, "DU/2000/1268"⟩, ⟨677, "DU/2001/875"⟩, ⟨677, "DU/2001/1085"⟩, ⟨677, "DU/2003/717"⟩, ⟨678, "DU/1997/24"⟩, ⟨678, "DU/1998/668"⟩, ⟨683, "DU/2003/1152"⟩, ⟨683, "DU/2003/1190"⟩, ⟨683, "DU/2003/1451"⟩, ⟨683, "DU/1997/602"⟩, ⟨684, "DU/2001/1447"⟩, ⟨684, "DU/2001/1800"⟩, ⟨684, "DU/2002/253"⟩, ⟨684, "DU/2002/676"⟩, ⟨684, "DU/2002/1070"⟩, ⟨684, "DU/2002/1112"⟩, ⟨684, "DU/2002/1271"⟩, ⟨684, "DU/2002/1682"⟩, ⟨684, "DU/2002/2058"⟩, ⟨684, "DU/2003/15"⟩, ⟨684, "DU/2003/717"⟩, ⟨684, "DU/2003/720"⟩, ⟨684, "DU/2003/874"⟩, ⟨684, "DU/2003/1152"⟩, ⟨684, "DU/1997/741"⟩, ⟨691, "DU/1997/943"⟩, ⟨692, "DU/2002/220"⟩, ⟨692, "DU/2002/558"⟩, ⟨692, "DU/2002/1271"⟩, ⟨692, "DU/2002/1806"⟩, ⟨692, "DU/1998/576"⟩, ⟨695, "DU/2002/220"⟩, ⟨695, "DU/2002/558"⟩, ⟨695, "DU/2002/1271"⟩, ⟨695, "DU/2002/1688"⟩, ⟨695, "DU/2002/1806"⟩, ⟨695, "DU/1998/578"⟩, ⟨696, "DU/2001/627"⟩, ⟨696, "DU/2002/676"⟩, ⟨696, "DU/2002/1271"⟩, ⟨696, "DU/2002/1957"⟩, ⟨696, "DU/2003/392"⟩, ⟨696, "DU/2003/717"⟩, ⟨704, "DU/2000/1268"⟩, ⟨704, "DU/2002/253"⟩, ⟨704, "DU/2003/717"⟩, ⟨708, "DU/1933/599"⟩, ⟨725, "DU/2000/1268"⟩, ⟨725, "DU/2002/253"⟩, ⟨725, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/2002/984"⟩, ⟨116, "DU/2001/1229"⟩, ⟨116, "DU/2002/984"⟩, ⟨340, "DU/1997/117"⟩, ⟨652, "DU/2000/295"⟩, ⟨652, "DU/2002/984"⟩, ⟨653, "DU/1997/89"⟩, ⟨653, "DU/1997/932"⟩, ⟨653, "DU/2000/270"⟩, ⟨653, "DU/2003/1302"⟩, ⟨654, "DU/1991/203"⟩, ⟨655, "DU/1993/431"⟩, ⟨656, "DU/2000/1086"⟩, ⟨656, "DU/2001/1229"⟩, ⟨656, "DU/2001/1363"⟩, ⟨659, "DU/2001/1591"⟩, ⟨659, "DU/2002/984"⟩, ⟨660, "DU/2000/679"⟩, ⟨660, "DU/2002/984"⟩, ⟨663, "DU/2001/1079"⟩, ⟨663, "DU/1991/492"⟩, ⟨666, "DU/2001/123"⟩, ⟨674, "DU/2001/1192"⟩, ⟨677, "DU/2002/984"⟩, ⟨678, "DU/2002/984"⟩, ⟨683, "DU/2003/515"⟩, ⟨683, "DU/2003/1302"⟩, ⟨684, "DU/2000/543"⟩, ⟨684, "DU/2002/984"⟩, ⟨691, "DU/2003/1548"⟩, ⟨692, "DU/2001/1590"⟩, ⟨695, "DU/2001/1592"⟩, ⟨695, "DU/2002/984"⟩, ⟨696, "DU/2001/1229"⟩, ⟨696, "DU/2002/984"⟩, ⟨704, "DU/1999/1150"⟩, ⟨704, "DU/2002/984"⟩, ⟨704, "DU/1962/48"⟩, ⟨708, "DU/1928/265"⟩, ⟨708, "DU/1933/62"⟩, ⟨708, "DU/1934/976"⟩, ⟨708, "DU/1949/180"⟩, ⟨725, "DU/1999/1150"⟩, ⟨725, "DU/2002/984"⟩, ⟨725, "DU/1962/48"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1568

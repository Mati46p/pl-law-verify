import PlLaw.Ext

/-! DU/2006/1119: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1119
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/359" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/2260" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2004/623" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1202" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2005/2080" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2258" => .obowiazujacy
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2006/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2005/1398"⟩, ⟨4, "DU/2000/1252"⟩, ⟨4, "DU/1997/939"⟩, ⟨4, "DU/1997/938"⟩, ⟨5, "DU/2004/1207"⟩, ⟨5, "DU/2005/1202"⟩, ⟨5, "DU/2004/1205"⟩, ⟨5, "DU/2005/1538"⟩, ⟨5, "DU/2003/1153"⟩, ⟨5, "DU/1997/934"⟩, ⟨6, "DU/2005/1249"⟩, ⟨6, "DU/2006/825"⟩, ⟨6, "DU/2003/1153"⟩, ⟨7, "DU/2005/1538"⟩, ⟨7, "DU/2006/708"⟩, ⟨7, "DU/2005/1539"⟩, ⟨7, "DU/2004/1546"⟩, ⟨7, "DU/2005/1537"⟩, ⟨7, "DU/2000/1099"⟩, ⟨8, "DU/2004/870"⟩, ⟨8, "DU/2004/959"⟩, ⟨9, "DU/2005/719"⟩, ⟨10, "DU/2003/1153"⟩, ⟨35, "DU/1964/296"⟩, ⟨37, "DU/1997/934"⟩, ⟨37, "DU/2000/1099"⟩, ⟨60, "DU/1974/141"⟩, ⟨66, "DU/1960/168"⟩, ⟨67, "DU/1960/168"⟩, ⟨79, "DU/2000/1037"⟩, ⟨152, "DU/2005/1538"⟩, ⟨161, "DU/1964/296"⟩, ⟨169, "DU/2006/708"⟩, ⟨169, "DU/2006/711"⟩, ⟨169, "DU/2006/935"⟩, ⟨169, "DU/1966/151"⟩, ⟨170, "DU/1991/350"⟩, ⟨172, "DU/1992/86"⟩, ⟨173, "DU/1994/591"⟩, ⟨185, "DU/1995/654"⟩, ⟨186, "DU/1996/406"⟩, ⟨186, "DU/1996/775"⟩, ⟨186, "DU/1997/770"⟩, ⟨186, "DU/1997/939"⟩, ⟨190, "DU/1997/679"⟩, ⟨191, "DU/1997/934"⟩, ⟨202, "DU/1997/939"⟩, ⟨219, "DU/2005/1539"⟩, ⟨219, "DU/1997/940"⟩, ⟨220, "DU/2005/1398"⟩, ⟨220, "DU/1997/938"⟩, ⟨228, "DU/1997/943"⟩, ⟨231, "DU/1998/887"⟩, ⟨232, "DU/2000/580"⟩, ⟨233, "DU/2000/948"⟩, ⟨234, "DU/2005/1537"⟩, ⟨234, "DU/2005/1538"⟩, ⟨234, "DU/2000/1099"⟩, ⟨246, "DU/2000/1252"⟩, ⟨248, "DU/2001/1189"⟩, ⟨253, "DU/2001/1351"⟩, ⟨256, "DU/2002/1178"⟩, ⟨256, "DU/2003/2260"⟩, ⟨256, "DU/2004/870"⟩, ⟨257, "DU/2004/870"⟩, ⟨257, "DU/2004/959"⟩, ⟨263, "DU/2004/623"⟩, ⟨263, "DU/2004/1203"⟩, ⟨264, "DU/2003/535"⟩, ⟨268, "DU/2003/594"⟩, ⟨268, "DU/2003/2124"⟩, ⟨268, "DU/2004/870"⟩, ⟨274, "DU/2003/1152"⟩, ⟨275, "DU/2003/1153"⟩, ⟨287, "DU/2004/1205"⟩, ⟨287, "DU/2005/1538"⟩, ⟨293, "DU/2004/1207"⟩, ⟨293, "DU/2005/1202"⟩, ⟨299, "DU/2004/1546"⟩, ⟨302, "DU/2005/719"⟩, ⟨341, "DU/2005/1249"⟩, ⟨341, "DU/2006/825"⟩, ⟨344, "DU/2005/2258"⟩, ⟨345, "DU/2005/1537"⟩, ⟨361, "DU/2005/1538"⟩, ⟨361, "DU/2006/708"⟩, ⟨370, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2002/665"⟩, ⟨4, "DU/2005/2"⟩, ⟨5, "DU/2004/1667"⟩, ⟨6, "DU/2003/1151"⟩, ⟨6, "DU/2003/1154"⟩, ⟨7, "DU/2005/1019"⟩, ⟨8, "DU/2002/1385"⟩, ⟨37, "DU/2003/1154"⟩, ⟨60, "DU/1998/94"⟩, ⟨66, "DU/2000/1071"⟩, ⟨169, "DU/2005/1954"⟩, ⟨170, "DU/2000/176"⟩, ⟨171, "DU/2004/65"⟩, ⟨171, "DU/1991/442"⟩, ⟨172, "DU/2000/654"⟩, ⟨173, "DU/2002/694"⟩, ⟨183, "DU/2001/359"⟩, ⟨183, "DU/1994/592"⟩, ⟨184, "DU/2000/131"⟩, ⟨184, "DU/1995/18"⟩, ⟨185, "DU/2000/1070"⟩, ⟨187, "DU/1997/675"⟩, ⟨191, "DU/2004/1667"⟩, ⟨202, "DU/2002/665"⟩, ⟨219, "DU/2003/919"⟩, ⟨219, "DU/2005/2104"⟩, ⟨220, "DU/2005/2"⟩, ⟨228, "DU/2003/1548"⟩, ⟨234, "DU/2005/1019"⟩, ⟨238, "DU/2003/1505"⟩, ⟨247, "DU/2005/2080"⟩, ⟨247, "DU/2000/1319"⟩, ⟨256, "DU/2004/1808"⟩, ⟨257, "DU/2002/1385"⟩, ⟨262, "DU/2002/2052"⟩, ⟨262, "DU/2004/219"⟩, ⟨263, "DU/2003/424"⟩, ⟨269, "DU/2003/1151"⟩, ⟨286, "DU/2003/1154"⟩, ⟨344, "DU/2005/1362"⟩, ⟨398, "DU/1999/483"⟩, ⟨399, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1119

import PlLaw.Ext

/-! DU/1984/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1938/608" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/173" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2003/2261" => .obowiazujacy
  | "DU/2007/1650" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1589" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1551" => .obowiazujacy
  | "DU/2011/459" => .obowiazujacy
  | "DU/2017/1414" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1330" => .uchylony
  | "DU/2018/1387" => .obowiazujacy
  | "DU/2018/1401" => .uchylony
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/1481" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1600" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1717" => .obowiazujacy
  | "DU/2018/475" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/24"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1989/187"⟩, ⟨2, "DU/1990/173"⟩, ⟨4, "DU/1996/542"⟩, ⟨5, "DU/1997/554"⟩, ⟨5, "DU/1997/1083"⟩, ⟨5, "DU/1998/715"⟩, ⟨5, "DU/2009/1589"⟩, ⟨6, "DU/1997/770"⟩, ⟨7, "DU/1999/999"⟩, ⟨8, "DU/2001/1198"⟩, ⟨9, "DU/2002/1271"⟩, ⟨9, "DU/2003/2261"⟩, ⟨9, "DU/2007/1650"⟩, ⟨10, "DU/2007/590"⟩, ⟨11, "DU/2010/1228"⟩, ⟨12, "DU/2010/1551"⟩, ⟨13, "DU/2011/459"⟩, ⟨14, "DU/2011/1204"⟩, ⟨15, "DU/2012/1136"⟩, ⟨16, "DU/2013/771"⟩, ⟨17, "DU/2017/2173"⟩, ⟨18, "DU/2018/1570"⟩, ⟨20, "DU/1984/24"⟩, ⟨21, "DU/1989/187"⟩, ⟨22, "DU/1990/173"⟩, ⟨24, "DU/1996/542"⟩, ⟨25, "DU/1997/554"⟩, ⟨25, "DU/1997/1083"⟩, ⟨25, "DU/1998/715"⟩, ⟨25, "DU/2009/1589"⟩, ⟨26, "DU/1997/770"⟩, ⟨27, "DU/1999/999"⟩, ⟨28, "DU/2001/1198"⟩, ⟨29, "DU/2002/1271"⟩, ⟨29, "DU/2003/2261"⟩, ⟨29, "DU/2007/1650"⟩, ⟨30, "DU/2007/590"⟩, ⟨31, "DU/2010/1228"⟩, ⟨32, "DU/2011/459"⟩, ⟨33, "DU/2011/1204"⟩, ⟨34, "DU/2012/1136"⟩, ⟨35, "DU/2013/771"⟩, ⟨36, "DU/2017/2173"⟩, ⟨37, "DU/2018/1570"⟩, ⟨42, "DU/2018/1669"⟩, ⟨42, "DU/2001/1198"⟩, ⟨129, "DU/1964/296"⟩, ⟨142, "DU/2017/2111"⟩, ⟨142, "DU/2018/650"⟩, ⟨142, "DU/2018/915"⟩, ⟨142, "DU/2018/1717"⟩, ⟨142, "DU/1993/34"⟩, ⟨146, "DU/1997/553"⟩, ⟨203, "DU/2018/1560"⟩, ⟨203, "DU/2007/590"⟩, ⟨250, "DU/1964/296"⟩, ⟨252, "DU/1964/296"⟩, ⟨264, "DU/2018/1039"⟩, ⟨264, "DU/2018/1387"⟩, ⟨264, "DU/2018/1467"⟩, ⟨264, "DU/2018/1481"⟩, ⟨264, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨3, "DU/1991/442"⟩, ⟨23, "DU/1991/442"⟩, ⟨42, "DU/2018/1330"⟩, ⟨142, "DU/2017/1414"⟩, ⟨146, "DU/2018/1600"⟩, ⟨203, "DU/2018/1401"⟩, ⟨264, "DU/2018/475"⟩, ⟨274, "DU/1938/608"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_24

import PlLaw.Ext

/-! DU/2021/1666: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1666
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2006/550" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/584" => .obowiazujacy
  | "DU/2008/778" => .obowiazujacy
  | "DU/2009/805" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2019/1205" => .uchylony
  | "DU/2019/263" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1575" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/815" => .uchylony
  | "DU/2020/842" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1131" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/457" => .uchylony
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/955" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1991/234"⟩, ⟨4, "DU/2021/1162"⟩, ⟨4, "DU/1974/141"⟩, ⟨7, "DU/2021/1621"⟩, ⟨7, "DU/1999/636"⟩, ⟨8, "DU/2021/1621"⟩, ⟨8, "DU/2002/1673"⟩, ⟨12, "DU/1991/234"⟩, ⟨13, "DU/1991/234"⟩, ⟨14, "DU/2006/550"⟩, ⟨14, "DU/2008/584"⟩, ⟨14, "DU/2008/778"⟩, ⟨14, "DU/2009/805"⟩, ⟨18, "DU/1994/591"⟩, ⟨76, "DU/1994/591"⟩, ⟨120, "DU/2002/1204"⟩, ⟨130, "DU/2008/1570"⟩, ⟨158, "DU/1994/591"⟩, ⟨181, "DU/1994/591"⟩, ⟨182, "DU/1994/591"⟩, ⟨188, "DU/2021/1641"⟩, ⟨188, "DU/1995/439"⟩, ⟨289, "DU/1994/591"⟩, ⟨294, "DU/1994/591"⟩, ⟨300, "DU/2021/1005"⟩, ⟨300, "DU/2021/1595"⟩, ⟨300, "DU/2001/1148"⟩, ⟨302, "DU/1964/296"⟩, ⟨303, "DU/1966/151"⟩, ⟨304, "DU/1991/234"⟩, ⟨307, "DU/1992/86"⟩, ⟨308, "DU/1997/939"⟩, ⟨309, "DU/2021/255"⟩, ⟨309, "DU/2000/959"⟩, ⟨311, "DU/2021/680"⟩, ⟨311, "DU/2021/1177"⟩, ⟨311, "DU/2021/1535"⟩, ⟨311, "DU/2021/1598"⟩, ⟨311, "DU/2016/996"⟩, ⟨319, "DU/2021/1641"⟩, ⟨319, "DU/1995/439"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2019/263"⟩, ⟨4, "DU/2020/1320"⟩, ⟨7, "DU/2021/1133"⟩, ⟨8, "DU/2019/1205"⟩, ⟨18, "DU/2021/217"⟩, ⟨120, "DU/2020/344"⟩, ⟨130, "DU/2020/1845"⟩, ⟨188, "DU/2021/955"⟩, ⟨300, "DU/2021/457"⟩, ⟨302, "DU/2020/1575"⟩, ⟨303, "DU/2020/1427"⟩, ⟨304, "DU/2019/263"⟩, ⟨307, "DU/2020/1406"⟩, ⟨308, "DU/2020/1896"⟩, ⟨309, "DU/2020/815"⟩, ⟨310, "DU/2021/1131"⟩, ⟨310, "DU/2003/1750"⟩, ⟨311, "DU/2020/842"⟩, ⟨319, "DU/2021/955"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1666

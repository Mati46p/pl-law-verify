import PlLaw.Ext

/-! DU/1995/654: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_654
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/270" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/93"⟩, ⟨16, "DU/1997/938"⟩, ⟨22, "DU/1997/940"⟩, ⟨23, "DU/2004/1546"⟩, ⟨34, "DU/2004/1546"⟩, ⟨60, "DU/1964/93"⟩, ⟨91, "DU/2026/986"⟩, ⟨93, "DU/1982/210"⟩, ⟨97, "DU/2013/1304"⟩, ⟨98, "DU/2026/986"⟩, ⟨105, "DU/2006/1844"⟩, ⟨106, "DU/2006/1844"⟩, ⟨120, "DU/2002/1922"⟩, ⟨125, "DU/2022/1488"⟩, ⟨133, "DU/2001/27"⟩, ⟨146, "DU/2003/873"⟩, ⟨158, "DU/2003/873"⟩, ⟨160, "DU/2003/873"⟩, ⟨161, "DU/2019/1818"⟩, ⟨171, "DU/1991/350"⟩, ⟨172, "DU/1992/86"⟩, ⟨173, "DU/1998/930"⟩, ⟨174, "DU/2004/535"⟩, ⟨184, "DU/2018/1540"⟩, ⟨195, "DU/2001/733"⟩, ⟨204, "DU/1992/86"⟩, ⟨207, "DU/2001/733"⟩, ⟨213, "DU/1982/210"⟩, ⟨221, "DU/2021/11"⟩, ⟨248, "DU/2001/733"⟩, ⟨249, "DU/2017/1529"⟩, ⟨256, "DU/2008/1459"⟩, ⟨257, "DU/2019/1696"⟩, ⟨258, "DU/2015/1777"⟩, ⟨264, "DU/2003/873"⟩, ⟨265, "DU/2004/1546"⟩, ⟨277, "DU/1983/207"⟩, ⟨284, "DU/2006/1844"⟩, ⟨285, "DU/2001/733"⟩, ⟨286, "DU/1996/32"⟩, ⟨313, "DU/2001/734"⟩, ⟨324, "DU/2001/734"⟩, ⟨330, "DU/2003/873"⟩, ⟨333, "DU/2003/873"⟩, ⟨336, "DU/2006/1844"⟩, ⟨348, "DU/2001/733"⟩, ⟨359, "DU/2001/733"⟩, ⟨373, "DU/2006/1844"⟩, ⟨379, "DU/1996/32"⟩, ⟨388, "DU/1998/1118"⟩, ⟨393, "DU/1998/1118"⟩, ⟨405, "DU/2006/1844"⟩, ⟨407, "DU/2001/733"⟩, ⟨408, "DU/1997/741"⟩, ⟨410, "DU/2006/1844"⟩, ⟨422, "DU/1994/414"⟩, ⟨424, "DU/2006/1844"⟩, ⟨426, "DU/1997/741"⟩, ⟨438, "DU/1997/939"⟩, ⟨445, "DU/1994/388"⟩, ⟨446, "DU/1994/388"⟩, ⟨447, "DU/1994/388"⟩, ⟨451, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨463, "DU/1947/270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_654

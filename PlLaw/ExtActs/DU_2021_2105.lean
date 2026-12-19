import PlLaw.Ext

/-! DU/2021/2105: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2105
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2014/1328" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨2, "DU/2004/1546"⟩, ⟨41, "DU/1992/86"⟩, ⟨144, "DU/1966/151"⟩, ⟨147, "DU/1994/591"⟩, ⟨148, "DU/1994/600"⟩, ⟨154, "DU/1996/492"⟩, ⟨157, "DU/1997/926"⟩, ⟨163, "DU/2004/535"⟩, ⟨169, "DU/1991/350"⟩, ⟨201, "DU/2016/1947"⟩, ⟨202, "DU/1992/86"⟩, ⟨219, "DU/1998/887"⟩, ⟨228, "DU/2004/2135"⟩, ⟨238, "DU/1998/930"⟩, ⟨305, "DU/2004/2135"⟩, ⟨311, "DU/2004/2135"⟩, ⟨320, "DU/1998/1118"⟩, ⟨320, "DU/2004/2135"⟩, ⟨321, "DU/1999/930"⟩, ⟨334, "DU/2000/959"⟩, ⟨335, "DU/2003/2255"⟩, ⟨338, "DU/2004/535"⟩, ⟨373, "DU/2018/646"⟩, ⟨373, "DU/2011/1175"⟩, ⟨390, "DU/2018/646"⟩, ⟨391, "DU/2018/646"⟩, ⟨401, "DU/2011/1175"⟩, ⟨409, "DU/2006/1225"⟩, ⟨422, "DU/2004/2135"⟩, ⟨427, "DU/1998/887"⟩, ⟨427, "DU/1991/350"⟩, ⟨440, "DU/1991/350"⟩, ⟨443, "DU/1991/350"⟩, ⟨445, "DU/2007/1378"⟩, ⟨446, "DU/2009/11"⟩, ⟨448, "DU/2014/1328"⟩, ⟨449, "DU/2016/1947"⟩, ⟨457, "DU/2004/535"⟩, ⟨466, "DU/2017/648"⟩, ⟨469, "DU/2018/646"⟩, ⟨471, "DU/2011/1175"⟩, ⟨472, "DU/2018/647"⟩, ⟨473, "DU/2018/1162"⟩, ⟨484, "DU/2019/2200"⟩, ⟨487, "DU/2020/2320"⟩, ⟨494, "DU/2020/321"⟩, ⟨520, "DU/2005/1539"⟩, ⟨668, "DU/1994/591"⟩, ⟨668, "DU/1998/887"⟩, ⟨668, "DU/1998/1118"⟩, ⟨668, "DU/2003/2255"⟩, ⟨668, "DU/2007/1378"⟩, ⟨668, "DU/2018/647"⟩, ⟨668, "DU/2019/2200"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨220, "DU/2004/1001"⟩, ⟨559, "DU/2004/1001"⟩, ⟨560, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2105

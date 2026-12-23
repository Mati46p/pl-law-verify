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
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2014/1328" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨39, "DU/1992/86"⟩, ⟨131, "DU/1966/151"⟩, ⟨133, "DU/1994/591"⟩, ⟨134, "DU/1994/600"⟩, ⟨139, "DU/1996/492"⟩, ⟨142, "DU/1997/926"⟩, ⟨201, "DU/1998/887"⟩, ⟨214, "DU/1998/930"⟩, ⟨277, "DU/2004/2135"⟩, ⟨283, "DU/2004/2135"⟩, ⟨292, "DU/1998/1118"⟩, ⟨293, "DU/1999/930"⟩, ⟨306, "DU/2000/959"⟩, ⟨307, "DU/2003/2255"⟩, ⟨310, "DU/2004/535"⟩, ⟨385, "DU/2004/2135"⟩, ⟨408, "DU/2007/1378"⟩, ⟨409, "DU/2009/11"⟩, ⟨411, "DU/2014/1328"⟩, ⟨412, "DU/2016/1947"⟩, ⟨429, "DU/2017/648"⟩, ⟨432, "DU/2018/646"⟩, ⟨435, "DU/2018/647"⟩, ⟨436, "DU/2018/1162"⟩, ⟨447, "DU/2019/2200"⟩, ⟨457, "DU/2020/321"⟩, ⟨483, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨523, "DU/2004/1001"⟩, ⟨524, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2105

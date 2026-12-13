import PlLaw.Ext

/-! DU/2018/2193: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2193
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1010" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1768" => .uchylony
  | "DU/2017/2291" => .uchylony
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1184" => .uchylony
  | "DU/2018/1291" => .obowiazujacy
  | "DU/2018/1314" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1499" => .obowiazujacy
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1530" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/2106" => .uchylony
  | "DU/2018/2115" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/377" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/508" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨95, "DU/1992/86"⟩, ⟨198, "DU/1997/926"⟩, ⟨315, "DU/2018/1356"⟩, ⟨315, "DU/2018/1499"⟩, ⟨315, "DU/2018/1629"⟩, ⟨315, "DU/2018/2192"⟩, ⟨315, "DU/1966/151"⟩, ⟨319, "DU/2018/1467"⟩, ⟨319, "DU/2018/1669"⟩, ⟨319, "DU/1982/124"⟩, ⟨320, "DU/1982/145"⟩, ⟨321, "DU/2018/398"⟩, ⟨321, "DU/2018/723"⟩, ⟨321, "DU/2018/1629"⟩, ⟨321, "DU/2018/1669"⟩, ⟨321, "DU/1991/91"⟩, ⟨322, "DU/2018/650"⟩, ⟨322, "DU/2018/1162"⟩, ⟨322, "DU/2018/1669"⟩, ⟨322, "DU/1994/600"⟩, ⟨323, "DU/2018/2192"⟩, ⟨323, "DU/1999/930"⟩, ⟨330, "DU/2018/650"⟩, ⟨330, "DU/2018/723"⟩, ⟨330, "DU/2018/1669"⟩, ⟨330, "DU/1996/475"⟩, ⟨331, "DU/2001/509"⟩, ⟨332, "DU/2018/2161"⟩, ⟨333, "DU/2004/535"⟩, ⟨340, "DU/2016/1947"⟩, ⟨353, "DU/2017/648"⟩, ⟨353, "DU/2018/723"⟩, ⟨353, "DU/2018/1499"⟩, ⟨356, "DU/2017/1089"⟩, ⟨356, "DU/2018/398"⟩, ⟨356, "DU/2018/1669"⟩, ⟨357, "DU/2018/1291"⟩, ⟨365, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1509"⟩, ⟨95, "DU/2018/1036"⟩, ⟨198, "DU/2018/800"⟩, ⟨315, "DU/2018/1314"⟩, ⟨319, "DU/2018/1184"⟩, ⟨320, "DU/2018/2115"⟩, ⟨321, "DU/2017/2291"⟩, ⟨321, "DU/2018/1496"⟩, ⟨322, "DU/2017/1010"⟩, ⟨323, "DU/2018/1958"⟩, ⟨330, "DU/2018/377"⟩, ⟨331, "DU/2018/2106"⟩, ⟨332, "DU/2018/1530"⟩, ⟨332, "DU/2003/1966"⟩, ⟨333, "DU/2018/2174"⟩, ⟨340, "DU/2018/508"⟩, ⟨365, "DU/2017/1768"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2193

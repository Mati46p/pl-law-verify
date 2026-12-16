import PlLaw.Ext

/-! DU/2023/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/1051" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/717"⟩, ⟨1, "DU/1959/62"⟩, ⟨1, "DU/1990/95"⟩, ⟨1, "DU/1991/464"⟩, ⟨1, "DU/1994/388"⟩, ⟨1, "DU/1995/78"⟩, ⟨1, "DU/1998/576"⟩, ⟨1, "DU/2001/906"⟩, ⟨1, "DU/2003/592"⟩, ⟨1, "DU/2005/1399"⟩, ⟨1, "DU/2008/1227"⟩, ⟨1, "DU/2010/675"⟩, ⟨1, "DU/2011/981"⟩, ⟨1, "DU/2011/1385"⟩, ⟨1, "DU/2015/1777"⟩, ⟨1, "DU/2016/961"⟩, ⟨1, "DU/2017/1529"⟩, ⟨1, "DU/2019/1589"⟩, ⟨174, "DU/1994/414"⟩, ⟨211, "DU/1959/62"⟩, ⟨212, "DU/1985/49"⟩, ⟨213, "DU/1985/60"⟩, ⟨214, "DU/1989/163"⟩, ⟨218, "DU/1990/95"⟩, ⟨226, "DU/1991/131"⟩, ⟨230, "DU/1991/444"⟩, ⟨231, "DU/1991/464"⟩, ⟨241, "DU/1994/363"⟩, ⟨246, "DU/1994/388"⟩, ⟨247, "DU/1994/414"⟩, ⟨252, "DU/1994/627"⟩, ⟨253, "DU/1995/78"⟩, ⟨261, "DU/1997/348"⟩, ⟨262, "DU/1997/741"⟩, ⟨271, "DU/1998/576"⟩, ⟨274, "DU/2001/627"⟩, ⟨286, "DU/2001/747"⟩, ⟨290, "DU/2001/906"⟩, ⟨294, "DU/2003/717"⟩, ⟨295, "DU/2002/1112"⟩, ⟨303, "DU/2003/592"⟩, ⟨307, "DU/2003/1568"⟩, ⟨315, "DU/2004/880"⟩, ⟨325, "DU/2005/1399"⟩, ⟨326, "DU/2006/1635"⟩, ⟨327, "DU/2008/1227"⟩, ⟨337, "DU/2009/700"⟩, ⟨338, "DU/2010/675"⟩, ⟨339, "DU/2010/857"⟩, ⟨340, "DU/2011/13"⟩, ⟨341, "DU/2011/981"⟩, ⟨358, "DU/2011/789"⟩, ⟨359, "DU/2011/1385"⟩, ⟨360, "DU/2013/21"⟩, ⟨361, "DU/2015/1265"⟩, ⟨362, "DU/2015/1777"⟩, ⟨394, "DU/2016/585"⟩, ⟨395, "DU/2016/961"⟩, ⟨410, "DU/2017/820"⟩, ⟨411, "DU/2017/1529"⟩, ⟨413, "DU/2003/717"⟩, ⟨414, "DU/2017/1566"⟩, ⟨419, "DU/2018/1089"⟩, ⟨445, "DU/2018/1162"⟩, ⟨467, "DU/2019/630"⟩, ⟨470, "DU/2019/1589"⟩, ⟨471, "DU/2019/1924"⟩, ⟨472, "DU/2021/1177"⟩, ⟨473, "DU/2021/1551"⟩, ⟨484, "DU/2006/1658"⟩, ⟨498, "DU/2006/1658"⟩, ⟨544, "DU/2001/1051"⟩, ⟨544, "DU/2011/981"⟩, ⟨561, "DU/2001/1051"⟩, ⟨590, "DU/2023/1688"⟩, ⟨590, "DU/1994/414"⟩, ⟨590, "DU/2021/1177"⟩, ⟨591, "DU/2021/1177"⟩, ⟨591, "DU/1994/414"⟩, ⟨591, "DU/2016/996"⟩, ⟨594, "DU/2016/996"⟩, ⟨598, "DU/1997/939"⟩, ⟨598, "DU/2021/1177"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2018/1496"⟩, ⟨332, "DU/2018/1496"⟩, ⟨334, "DU/2018/1496"⟩, ⟨335, "DU/2018/1496"⟩, ⟨336, "DU/2018/1496"⟩, ⟨446, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1688

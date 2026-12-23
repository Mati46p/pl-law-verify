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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/717"⟩, ⟨176, "DU/1959/62"⟩, ⟨177, "DU/1985/49"⟩, ⟨178, "DU/1985/60"⟩, ⟨179, "DU/1989/163"⟩, ⟨183, "DU/1990/95"⟩, ⟨191, "DU/1991/131"⟩, ⟨195, "DU/1991/444"⟩, ⟨196, "DU/1991/464"⟩, ⟨206, "DU/1994/363"⟩, ⟨211, "DU/1994/388"⟩, ⟨212, "DU/1994/414"⟩, ⟨217, "DU/1994/627"⟩, ⟨218, "DU/1995/78"⟩, ⟨227, "DU/1997/348"⟩, ⟨228, "DU/1997/741"⟩, ⟨237, "DU/1998/576"⟩, ⟨240, "DU/2001/627"⟩, ⟨252, "DU/2001/747"⟩, ⟨256, "DU/2001/906"⟩, ⟨261, "DU/2002/1112"⟩, ⟨269, "DU/2003/592"⟩, ⟨273, "DU/2003/1568"⟩, ⟨281, "DU/2004/880"⟩, ⟨291, "DU/2005/1399"⟩, ⟨292, "DU/2006/1635"⟩, ⟨293, "DU/2008/1227"⟩, ⟨303, "DU/2009/700"⟩, ⟨304, "DU/2010/675"⟩, ⟨305, "DU/2010/857"⟩, ⟨306, "DU/2011/13"⟩, ⟨307, "DU/2011/981"⟩, ⟨324, "DU/2011/789"⟩, ⟨325, "DU/2011/1385"⟩, ⟨326, "DU/2013/21"⟩, ⟨327, "DU/2015/1265"⟩, ⟨328, "DU/2015/1777"⟩, ⟨358, "DU/2016/585"⟩, ⟨359, "DU/2016/961"⟩, ⟨372, "DU/2017/820"⟩, ⟨373, "DU/2017/1529"⟩, ⟨376, "DU/2017/1566"⟩, ⟨381, "DU/2018/1089"⟩, ⟨407, "DU/2018/1162"⟩, ⟨428, "DU/2019/630"⟩, ⟨431, "DU/2019/1589"⟩, ⟨432, "DU/2019/1924"⟩, ⟨433, "DU/2021/1177"⟩, ⟨434, "DU/2021/1551"⟩, ⟨445, "DU/2006/1658"⟩, ⟨458, "DU/2006/1658"⟩, ⟨505, "DU/2001/1051"⟩, ⟨505, "DU/2011/981"⟩, ⟨523, "DU/2001/1051"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨298, "DU/2018/1496"⟩, ⟨300, "DU/2018/1496"⟩, ⟨301, "DU/2018/1496"⟩, ⟨302, "DU/2018/1496"⟩, ⟨408, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1688

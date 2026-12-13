import PlLaw.Ext

/-! DU/2023/1681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1681
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/1854" => .uchylony
  | "DU/2021/2166" => .uchylony
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2022/1385" => .uchylony
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2411" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/403" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2022/553" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1385" => .uchylony
  | "DU/2023/1393" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1650" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/438" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/846" => .uchylony
  | "DU/2023/875" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨145, "DU/2007/905"⟩, ⟨145, "DU/2015/478"⟩, ⟨237, "DU/1966/151"⟩, ⟨239, "DU/2023/1130"⟩, ⟨239, "DU/1997/348"⟩, ⟨241, "DU/2023/1130"⟩, ⟨241, "DU/1997/348"⟩, ⟨242, "DU/2023/553"⟩, ⟨242, "DU/2023/967"⟩, ⟨242, "DU/2023/1506"⟩, ⟨242, "DU/2023/1597"⟩, ⟨242, "DU/1994/414"⟩, ⟨253, "DU/2023/1463"⟩, ⟨253, "DU/2001/27"⟩, ⟨254, "DU/2006/1200"⟩, ⟨255, "DU/2022/2411"⟩, ⟨255, "DU/2023/1597"⟩, ⟨255, "DU/2006/1199"⟩, ⟨256, "DU/2007/343"⟩, ⟨269, "DU/2021/255"⟩, ⟨274, "DU/2023/1597"⟩, ⟨274, "DU/2015/478"⟩, ⟨289, "DU/2016/831"⟩, ⟨290, "DU/2022/2243"⟩, ⟨290, "DU/2018/9"⟩, ⟨313, "DU/2023/1394"⟩, ⟨313, "DU/2023/1506"⟩, ⟨313, "DU/2018/317"⟩, ⟨314, "DU/2018/2073"⟩, ⟨317, "DU/2019/42"⟩, ⟨318, "DU/2019/1532"⟩, ⟨319, "DU/2019/1495"⟩, ⟨319, "DU/2020/568"⟩, ⟨319, "DU/2020/875"⟩, ⟨319, "DU/2020/2255"⟩, ⟨319, "DU/2021/255"⟩, ⟨319, "DU/2021/694"⟩, ⟨320, "DU/2021/234"⟩, ⟨328, "DU/2021/1093"⟩, ⟨332, "DU/2021/2269"⟩, ⟨333, "DU/2022/2243"⟩, ⟨333, "DU/2022/2687"⟩, ⟨333, "DU/2023/295"⟩, ⟨333, "DU/2023/1113"⟩, ⟨336, "DU/2005/1538"⟩, ⟨381, "DU/2023/295"⟩, ⟨381, "DU/2023/1598"⟩, ⟨381, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1385"⟩, ⟨237, "DU/2022/479"⟩, ⟨242, "DU/2023/682"⟩, ⟨253, "DU/2023/438"⟩, ⟨254, "DU/2023/846"⟩, ⟨255, "DU/2022/403"⟩, ⟨256, "DU/2023/1650"⟩, ⟨269, "DU/2010/1496"⟩, ⟨274, "DU/2023/1436"⟩, ⟨289, "DU/2021/2166"⟩, ⟨290, "DU/2021/1854"⟩, ⟨313, "DU/2023/875"⟩, ⟨317, "DU/2022/553"⟩, ⟨318, "DU/2023/1393"⟩, ⟨320, "DU/2023/1385"⟩, ⟨381, "DU/2023/120"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1681

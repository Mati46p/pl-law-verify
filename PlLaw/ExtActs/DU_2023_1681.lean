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
  | "DU/2001/508" => .obowiazujacy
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
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨16, "DU/2015/478"⟩, ⟨23, "DU/2015/478"⟩, ⟨76, "DU/2015/478"⟩, ⟨116, "DU/2001/508"⟩, ⟨161, "DU/2015/478"⟩, ⟨183, "DU/2007/905"⟩, ⟨183, "DU/2015/478"⟩, ⟨213, "DU/2018/317"⟩, ⟨323, "DU/1966/151"⟩, ⟨325, "DU/2023/1130"⟩, ⟨325, "DU/1997/348"⟩, ⟨326, "DU/1997/348"⟩, ⟨327, "DU/2023/1130"⟩, ⟨327, "DU/1997/348"⟩, ⟨328, "DU/1994/414"⟩, ⟨339, "DU/2001/27"⟩, ⟨340, "DU/2006/1200"⟩, ⟨341, "DU/2006/1199"⟩, ⟨342, "DU/2007/343"⟩, ⟨357, "DU/2021/255"⟩, ⟨362, "DU/2015/478"⟩, ⟨377, "DU/2016/831"⟩, ⟨378, "DU/2018/9"⟩, ⟨379, "DU/1997/348"⟩, ⟨403, "DU/2018/317"⟩, ⟨404, "DU/2018/2073"⟩, ⟨407, "DU/2019/42"⟩, ⟨408, "DU/2019/1532"⟩, ⟨409, "DU/2019/1495"⟩, ⟨410, "DU/2021/234"⟩, ⟨418, "DU/2021/1093"⟩, ⟨422, "DU/2021/2269"⟩, ⟨423, "DU/2022/2243"⟩, ⟨426, "DU/2005/1538"⟩, ⟨451, "DU/2021/1093"⟩, ⟨452, "DU/2021/1093"⟩, ⟨462, "DU/2021/1093"⟩, ⟨463, "DU/2021/1093"⟩, ⟨490, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨357, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1681

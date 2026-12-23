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
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨160, "DU/2007/905"⟩, ⟨160, "DU/2015/478"⟩, ⟨266, "DU/1966/151"⟩, ⟨268, "DU/2023/1130"⟩, ⟨268, "DU/1997/348"⟩, ⟨270, "DU/2023/1130"⟩, ⟨270, "DU/1997/348"⟩, ⟨271, "DU/1994/414"⟩, ⟨282, "DU/2001/27"⟩, ⟨283, "DU/2006/1200"⟩, ⟨284, "DU/2006/1199"⟩, ⟨285, "DU/2007/343"⟩, ⟨299, "DU/2021/255"⟩, ⟨304, "DU/2015/478"⟩, ⟨319, "DU/2016/831"⟩, ⟨320, "DU/2018/9"⟩, ⟨345, "DU/2018/317"⟩, ⟨346, "DU/2018/2073"⟩, ⟨349, "DU/2019/42"⟩, ⟨350, "DU/2019/1532"⟩, ⟨351, "DU/2019/1495"⟩, ⟨352, "DU/2021/234"⟩, ⟨360, "DU/2021/1093"⟩, ⟨364, "DU/2021/2269"⟩, ⟨365, "DU/2022/2243"⟩, ⟨391, "DU/2021/1093"⟩, ⟨392, "DU/2021/1093"⟩, ⟨404, "DU/2021/1093"⟩, ⟨405, "DU/2021/1093"⟩, ⟨433, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨299, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1681

import PlLaw.Ext

/-! DU/1997/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2024/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2000/1037"⟩, ⟨64, "DU/2021/1641"⟩, ⟨68, "DU/2000/1037"⟩, ⟨85, "DU/2000/1037"⟩, ⟨86, "DU/2003/535"⟩, ⟨87, "DU/2006/1119"⟩, ⟨91, "DU/2000/1037"⟩, ⟨93, "DU/2003/535"⟩, ⟨105, "DU/1964/296"⟩, ⟨131, "DU/1994/591"⟩, ⟨146, "DU/2000/1037"⟩, ⟨186, "DU/1964/296"⟩, ⟨207, "DU/1920/178"⟩, ⟨208, "DU/1920/178"⟩, ⟨213, "DU/1994/591"⟩, ⟨215, "DU/1994/591"⟩, ⟨216, "DU/1982/124"⟩, ⟨216, "DU/1982/145"⟩, ⟨217, "DU/1994/591"⟩, ⟨220, "DU/1994/591"⟩, ⟨222, "DU/1994/591"⟩, ⟨224, "DU/1994/591"⟩, ⟨225, "DU/2001/1070"⟩, ⟨228, "DU/2020/2320"⟩, ⟨230, "DU/2020/2320"⟩, ⟨267, "DU/2006/1119"⟩, ⟨269, "DU/2000/1037"⟩, ⟨274, "DU/2003/535"⟩, ⟨309, "DU/1964/296"⟩, ⟨345, "DU/1966/151"⟩, ⟨345, "DU/1964/296"⟩, ⟨346, "DU/1964/296"⟩, ⟨348, "DU/2001/733"⟩, ⟨349, "DU/2001/27"⟩, ⟨349, "DU/1994/388"⟩, ⟨376, "DU/2020/2320"⟩, ⟨425, "DU/2000/1037"⟩, ⟨468, "DU/2015/238"⟩, ⟨469, "DU/2015/238"⟩, ⟨528, "DU/2003/535"⟩, ⟨539, "DU/2016/996"⟩, ⟨540, "DU/2016/996"⟩, ⟨576, "DU/2000/1037"⟩, ⟨590, "DU/2003/873"⟩, ⟨621, "DU/2018/1000"⟩, ⟨621, "DU/2019/125"⟩, ⟨622, "DU/2024/619"⟩, ⟨629, "DU/2024/1863"⟩, ⟨632, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_769

import PlLaw.Ext

/-! DU/2019/1556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2332" => .uchylony
  | "DU/2019/1000" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/1120" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/161" => .uchylony
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/499" => .uchylony
  | "DU/2019/58" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | "DU/2019/768" => .uchylony
  | "DU/2019/864" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2019/924" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1123"⟩, ⟨0, "DU/2017/708"⟩, ⟨65, "DU/2019/125"⟩, ⟨65, "DU/2019/1091"⟩, ⟨65, "DU/1990/179"⟩, ⟨65, "DU/2017/708"⟩, ⟨66, "DU/1997/348"⟩, ⟨67, "DU/1997/602"⟩, ⟨81, "DU/2019/924"⟩, ⟨81, "DU/2019/1018"⟩, ⟨81, "DU/2019/1495"⟩, ⟨81, "DU/2019/1520"⟩, ⟨81, "DU/2019/1553"⟩, ⟨81, "DU/1997/926"⟩, ⟨82, "DU/1999/930"⟩, ⟨83, "DU/2019/1123"⟩, ⟨83, "DU/2001/1148"⟩, ⟨83, "DU/2017/708"⟩, ⟨84, "DU/2001/1371"⟩, ⟨85, "DU/2017/708"⟩, ⟨86, "DU/2017/708"⟩, ⟨87, "DU/2019/399"⟩, ⟨87, "DU/2019/959"⟩, ⟨87, "DU/2019/1495"⟩, ⟨87, "DU/2019/1542"⟩, ⟨87, "DU/2001/1381"⟩, ⟨91, "DU/2017/708"⟩, ⟨93, "DU/2017/708"⟩, ⟨97, "DU/2019/1495"⟩, ⟨97, "DU/2006/1635"⟩, ⟨98, "DU/2019/1123"⟩, ⟨98, "DU/2019/1495"⟩, ⟨98, "DU/2019/1501"⟩, ⟨98, "DU/2019/1520"⟩, ⟨98, "DU/2009/11"⟩, ⟨127, "DU/2019/730"⟩, ⟨127, "DU/2019/1520"⟩, ⟨127, "DU/2016/1947"⟩, ⟨129, "DU/2017/708"⟩, ⟨132, "DU/2017/708"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2332"⟩, ⟨65, "DU/2019/161"⟩, ⟨66, "DU/2019/755"⟩, ⟨67, "DU/2018/1990"⟩, ⟨81, "DU/2019/900"⟩, ⟨82, "DU/2018/1958"⟩, ⟨83, "DU/2019/1120"⟩, ⟨84, "DU/2019/58"⟩, ⟨87, "DU/2019/499"⟩, ⟨97, "DU/2019/1000"⟩, ⟨98, "DU/2019/864"⟩, ⟨127, "DU/2019/768"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1556

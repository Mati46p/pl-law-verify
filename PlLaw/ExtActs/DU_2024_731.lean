import PlLaw.Ext

/-! DU/2024/731: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_731
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1169" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/2240" => .uchylony
  | "DU/2022/2245" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2023/1028" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1440" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1809" => .uchylony
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/2699" => .obowiazujacy
  | "DU/2023/2778" => .uchylony
  | "DU/2023/285" => .uchylony
  | "DU/2023/748" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/30" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/395" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/653" => .obowiazujacy
  | "DU/2024/697" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/725" => .uchylony
  | "DU/2024/728" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2024/731"⟩, ⟨16, "DU/2011/1175"⟩, ⟨34, "DU/2023/1720"⟩, ⟨34, "DU/2019/2019"⟩, ⟨38, "DU/2023/1440"⟩, ⟨38, "DU/2019/848"⟩, ⟨40, "DU/2011/13"⟩, ⟨45, "DU/2012/1169"⟩, ⟨45, "DU/2018/1217"⟩, ⟨64, "DU/2024/731"⟩, ⟨64, "DU/2019/1696"⟩, ⟨81, "DU/2023/1285"⟩, ⟨81, "DU/2023/1394"⟩, ⟨81, "DU/2023/1723"⟩, ⟨81, "DU/2024/653"⟩, ⟨81, "DU/2022/2339"⟩, ⟨81, "DU/2011/715"⟩, ⟨81, "DU/2017/819"⟩, ⟨82, "DU/2024/722"⟩, ⟨82, "DU/2005/1538"⟩, ⟨83, "DU/2011/1175"⟩, ⟨84, "DU/2022/1722"⟩, ⟨84, "DU/2024/96"⟩, ⟨84, "DU/2024/731"⟩, ⟨84, "DU/1993/34"⟩, ⟨97, "DU/1997/776"⟩, ⟨100, "DU/1997/776"⟩, ⟨154, "DU/1993/34"⟩, ⟨168, "DU/1993/34"⟩, ⟨169, "DU/1993/34"⟩, ⟨179, "DU/2019/1696"⟩, ⟨180, "DU/1994/414"⟩, ⟨343, "DU/2019/1696"⟩, ⟨349, "DU/2004/535"⟩, ⟨365, "DU/2024/467"⟩, ⟨365, "DU/2023/1860"⟩, ⟨365, "DU/2023/2699"⟩, ⟨365, "DU/2012/1529"⟩, ⟨365, "DU/2020/2320"⟩, ⟨421, "DU/2019/1696"⟩, ⟨460, "DU/2019/1696"⟩, ⟨576, "DU/2012/1529"⟩, ⟨589, "DU/2016/1823"⟩, ⟨594, "DU/2018/646"⟩, ⟨595, "DU/1960/168"⟩, ⟨641, "DU/2019/1696"⟩, ⟨643, "DU/2019/1696"⟩, ⟨645, "DU/2023/1688"⟩, ⟨645, "DU/2023/2029"⟩, ⟨645, "DU/1991/131"⟩, ⟨646, "DU/2001/43"⟩, ⟨647, "DU/2001/1371"⟩, ⟨648, "DU/2002/1112"⟩, ⟨649, "DU/2003/789"⟩, ⟨651, "DU/2011/1175"⟩, ⟨652, "DU/2023/748"⟩, ⟨652, "DU/2013/1635"⟩, ⟨653, "DU/2023/1723"⟩, ⟨653, "DU/2023/1843"⟩, ⟨653, "DU/2015/1348"⟩, ⟨657, "DU/2019/1696"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2024/30"⟩, ⟨34, "DU/2023/1605"⟩, ⟨40, "DU/2023/2778"⟩, ⟨64, "DU/2022/2240"⟩, ⟨81, "DU/2023/1028"⟩, ⟨81, "DU/2022/2245"⟩, ⟨84, "DU/2024/34"⟩, ⟨97, "DU/2024/44"⟩, ⟨180, "DU/2024/725"⟩, ⟨349, "DU/2024/361"⟩, ⟨365, "DU/2023/1640"⟩, ⟨365, "DU/2023/285"⟩, ⟨594, "DU/2024/236"⟩, ⟨595, "DU/2024/572"⟩, ⟨645, "DU/2023/960"⟩, ⟨646, "DU/2024/395"⟩, ⟨647, "DU/2024/728"⟩, ⟨648, "DU/2023/2110"⟩, ⟨649, "DU/2024/697"⟩, ⟨650, "DU/2024/34"⟩, ⟨650, "DU/2004/1800"⟩, ⟨651, "DU/2024/30"⟩, ⟨653, "DU/2023/1809"⟩, ⟨657, "DU/2022/2240"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_731

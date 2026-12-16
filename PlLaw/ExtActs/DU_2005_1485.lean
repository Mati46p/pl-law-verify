import PlLaw.Ext

/-! DU/2005/1485: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1485
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/198" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2390" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/922" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1490" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1608" => .uchylony
  | "DU/2022/2241" => .uchylony
  | "DU/2022/2301" => .uchylony
  | "DU/2022/2474" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/498" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1308" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1426" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/165" => .uchylony
  | "DU/2023/172" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2600"⟩, ⟨0, "DU/2023/403"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1485"⟩, ⟨1, "DU/2022/2600"⟩, ⟨1, "DU/2023/403"⟩, ⟨19, "DU/2004/2135"⟩, ⟨22, "DU/2023/605"⟩, ⟨22, "DU/2023/650"⟩, ⟨22, "DU/2001/1381"⟩, ⟨27, "DU/2023/1088"⟩, ⟨27, "DU/2023/1234"⟩, ⟨27, "DU/2018/1668"⟩, ⟨50, "DU/2003/1143"⟩, ⟨57, "DU/2018/1490"⟩, ⟨62, "DU/2018/1490"⟩, ⟨79, "DU/2017/59"⟩, ⟨86, "DU/2023/1429"⟩, ⟨86, "DU/2011/887"⟩, ⟨88, "DU/2003/873"⟩, ⟨90, "DU/2015/1916"⟩, ⟨95, "DU/2015/1916"⟩, ⟨98, "DU/2023/240"⟩, ⟨98, "DU/2023/535"⟩, ⟨98, "DU/2023/803"⟩, ⟨98, "DU/1982/230"⟩, ⟨118, "DU/1982/230"⟩, ⟨178, "DU/1974/141"⟩, ⟨200, "DU/2001/1381"⟩, ⟨238, "DU/2016/1947"⟩, ⟨253, "DU/2018/138"⟩, ⟨253, "DU/2018/723"⟩, ⟨334, "DU/2001/1381"⟩, ⟨338, "DU/2001/1381"⟩, ⟨342, "DU/2001/1381"⟩, ⟨343, "DU/2001/1381"⟩, ⟨344, "DU/2001/1381"⟩, ⟨349, "DU/2001/1381"⟩, ⟨351, "DU/2001/1381"⟩, ⟨355, "DU/2001/1381"⟩, ⟨357, "DU/2001/1381"⟩, ⟨369, "DU/2001/1381"⟩, ⟨371, "DU/2001/1381"⟩, ⟨447, "DU/2001/1381"⟩, ⟨456, "DU/2022/2474"⟩, ⟨456, "DU/2008/730"⟩, ⟨528, "DU/2001/1381"⟩, ⟨529, "DU/2001/1381"⟩, ⟨545, "DU/2001/1381"⟩, ⟨546, "DU/2001/1381"⟩, ⟨547, "DU/2001/1381"⟩, ⟨555, "DU/2023/641"⟩, ⟨555, "DU/2023/803"⟩, ⟨555, "DU/2023/1414"⟩, ⟨555, "DU/2018/646"⟩, ⟨584, "DU/2015/1916"⟩, ⟨595, "DU/1964/296"⟩, ⟨680, "DU/2017/623"⟩, ⟨734, "DU/2010/618"⟩, ⟨764, "DU/2001/1381"⟩, ⟨770, "DU/2001/1381"⟩, ⟨933, "DU/2003/1143"⟩, ⟨933, "DU/2005/1462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/172"⟩, ⟨19, "DU/2022/2561"⟩, ⟨22, "DU/2022/2301"⟩, ⟨27, "DU/2023/742"⟩, ⟨50, "DU/2022/2241"⟩, ⟨79, "DU/2023/900"⟩, ⟨86, "DU/2023/1426"⟩, ⟨88, "DU/2023/571"⟩, ⟨90, "DU/2022/1608"⟩, ⟨98, "DU/2023/165"⟩, ⟨238, "DU/2023/615"⟩, ⟨253, "DU/2016/922"⟩, ⟨253, "DU/1997/883"⟩, ⟨555, "DU/2023/221"⟩, ⟨680, "DU/2023/1308"⟩, ⟨734, "DU/2022/498"⟩, ⟨933, "DU/2003/198"⟩, ⟨933, "DU/2004/2390"⟩, ⟨933, "DU/1997/468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1485

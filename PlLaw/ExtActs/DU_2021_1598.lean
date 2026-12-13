import PlLaw.Ext

/-! DU/2021/1598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/1436" => .uchylony
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/124" => .uchylony
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/212" => .uchylony
  | "DU/2019/2279" => .uchylony
  | "DU/2019/2325" => .uchylony
  | "DU/2020/103" => .uchylony
  | "DU/2020/1198" => .uchylony
  | "DU/2020/1228" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1415" => .uchylony
  | "DU/2020/1639" => .obowiazujacy
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2027" => .uchylony
  | "DU/2020/2059" => .uchylony
  | "DU/2020/2176" => .uchylony
  | "DU/2020/2299" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/762" => .uchylony
  | "DU/2020/794" => .uchylony
  | "DU/2020/842" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/112" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1135" => .obowiazujacy
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/140" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/72" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/680"⟩, ⟨0, "DU/2021/1177"⟩, ⟨0, "DU/2021/1535"⟩, ⟨0, "DU/2016/996"⟩, ⟨83, "DU/2015/1513"⟩, ⟨300, "DU/1992/86"⟩, ⟨303, "DU/2020/2320"⟩, ⟨303, "DU/1997/769"⟩, ⟨306, "DU/1997/926"⟩, ⟨307, "DU/1997/938"⟩, ⟨310, "DU/1997/939"⟩, ⟨317, "DU/2001/1351"⟩, ⟨327, "DU/2001/1198"⟩, ⟨330, "DU/2020/2299"⟩, ⟨330, "DU/2020/2320"⟩, ⟨330, "DU/2021/54"⟩, ⟨330, "DU/2021/159"⟩, ⟨330, "DU/2002/1270"⟩, ⟨331, "DU/2020/2320"⟩, ⟨331, "DU/2021/1080"⟩, ⟨331, "DU/2021/1177"⟩, ⟨331, "DU/2003/535"⟩, ⟨342, "DU/2021/680"⟩, ⟨342, "DU/2003/594"⟩, ⟨343, "DU/2021/694"⟩, ⟨343, "DU/2021/802"⟩, ⟨343, "DU/2021/1163"⟩, ⟨343, "DU/2021/1243"⟩, ⟨343, "DU/2004/535"⟩, ⟨344, "DU/2004/871"⟩, ⟨349, "DU/2021/680"⟩, ⟨349, "DU/2021/815"⟩, ⟨349, "DU/2006/1119"⟩, ⟨354, "DU/2009/308"⟩, ⟨355, "DU/2019/1798"⟩, ⟨355, "DU/2010/226"⟩, ⟨388, "DU/2020/1639"⟩, ⟨388, "DU/2021/355"⟩, ⟨388, "DU/2011/1175"⟩, ⟨389, "DU/2020/2320"⟩, ⟨389, "DU/2015/1348"⟩, ⟨390, "DU/2021/680"⟩, ⟨390, "DU/2015/1513"⟩, ⟨391, "DU/2020/2320"⟩, ⟨391, "DU/2016/2261"⟩, ⟨404, "DU/2017/1089"⟩, ⟨419, "DU/2019/2019"⟩, ⟨424, "DU/2020/2320"⟩, ⟨424, "DU/2021/72"⟩, ⟨424, "DU/2021/802"⟩, ⟨424, "DU/2021/1135"⟩, ⟨424, "DU/2021/1163"⟩, ⟨435, "DU/2021/355"⟩, ⟨435, "DU/2021/680"⟩, ⟨435, "DU/2021/1505"⟩, ⟨435, "DU/2021/1595"⟩, ⟨435, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/842"⟩, ⟨300, "DU/2020/1406"⟩, ⟨303, "DU/2021/112"⟩, ⟨306, "DU/2021/1540"⟩, ⟨307, "DU/2020/2027"⟩, ⟨310, "DU/2020/1896"⟩, ⟨317, "DU/2019/212"⟩, ⟨327, "DU/2020/2176"⟩, ⟨330, "DU/2019/2325"⟩, ⟨331, "DU/2020/1228"⟩, ⟨342, "DU/2020/1198"⟩, ⟨343, "DU/2021/685"⟩, ⟨344, "DU/2020/103"⟩, ⟨349, "DU/2020/2059"⟩, ⟨354, "DU/2016/1436"⟩, ⟨355, "DU/2018/124"⟩, ⟨388, "DU/2020/794"⟩, ⟨389, "DU/2019/2279"⟩, ⟨390, "DU/2021/140"⟩, ⟨391, "DU/2020/762"⟩, ⟨404, "DU/2020/1415"⟩, ⟨419, "DU/2021/1129"⟩, ⟨435, "DU/2021/328"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1598

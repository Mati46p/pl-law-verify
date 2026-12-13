import PlLaw.Ext

/-! DU/2024/123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2019/2170" => .obowiazujacy
  | "DU/2020/1907" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2021/1104" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1309" => .uchylony
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2267" => .uchylony
  | "DU/2022/2464" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2666" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1393" => .uchylony
  | "DU/2023/1400" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1772" => .uchylony
  | "DU/2023/1786" => .uchylony
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/1983" => .uchylony
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/21" => .uchylony
  | "DU/2023/2692" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/343" => .uchylony
  | "DU/2023/589" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/759" => .uchylony
  | "DU/2023/904" => .uchylony
  | "DU/2023/973" => .uchylony
  | "DU/2023/984" => .uchylony
  | "DU/2024/123" => .obowiazujacy
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1907"⟩, ⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2019/2136"⟩, ⟨1, "DU/2000/306"⟩, ⟨2, "DU/2023/1234"⟩, ⟨2, "DU/2023/1586"⟩, ⟨2, "DU/2023/1672"⟩, ⟨2, "DU/2023/2005"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/2009/1240"⟩, ⟨5, "DU/2023/1720"⟩, ⟨5, "DU/2019/1123"⟩, ⟨6, "DU/2023/1088"⟩, ⟨6, "DU/2023/1234"⟩, ⟨6, "DU/2023/1672"⟩, ⟨6, "DU/2023/1872"⟩, ⟨6, "DU/2023/2005"⟩, ⟨6, "DU/2018/1668"⟩, ⟨8, "DU/2018/1668"⟩, ⟨9, "DU/2018/1668"⟩, ⟨23, "DU/2009/1240"⟩, ⟨24, "DU/2018/1668"⟩, ⟨25, "DU/2023/1859"⟩, ⟨25, "DU/2018/1668"⟩, ⟨26, "DU/2018/1668"⟩, ⟨40, "DU/2009/1240"⟩, ⟨41, "DU/2021/1104"⟩, ⟨41, "DU/2021/1901"⟩, ⟨46, "DU/2024/18"⟩, ⟨46, "DU/2000/1037"⟩, ⟨57, "DU/2009/1240"⟩, ⟨59, "DU/2009/1240"⟩, ⟨74, "DU/2009/1240"⟩, ⟨80, "DU/2023/2776"⟩, ⟨80, "DU/2007/1379"⟩, ⟨83, "DU/2000/1037"⟩, ⟨94, "DU/2009/1240"⟩, ⟨110, "DU/2009/1240"⟩, ⟨112, "DU/2004/2135"⟩, ⟨118, "DU/2016/2259"⟩, ⟨119, "DU/2009/1240"⟩, ⟨122, "DU/2023/1586"⟩, ⟨122, "DU/2023/2005"⟩, ⟨122, "DU/2024/123"⟩, ⟨123, "DU/2023/2005"⟩, ⟨123, "DU/2017/2203"⟩, ⟨123, "DU/2022/583"⟩, ⟨124, "DU/2022/583"⟩, ⟨125, "DU/2023/2029"⟩, ⟨125, "DU/2023/1681"⟩, ⟨125, "DU/2023/2760"⟩, ⟨125, "DU/2015/1223"⟩, ⟨125, "DU/2019/1532"⟩, ⟨126, "DU/2023/1720"⟩, ⟨126, "DU/2023/2029"⟩, ⟨126, "DU/2006/61"⟩, ⟨126, "DU/2003/789"⟩, ⟨127, "DU/2023/1693"⟩, ⟨127, "DU/2023/2760"⟩, ⟨127, "DU/2022/1967"⟩, ⟨127, "DU/2009/1240"⟩, ⟨134, "DU/2009/1240"⟩, ⟨135, "DU/2022/583"⟩, ⟨142, "DU/2009/1240"⟩, ⟨148, "DU/2009/1240"⟩, ⟨150, "DU/2017/2203"⟩, ⟨151, "DU/1982/19"⟩, ⟨151, "DU/2022/583"⟩, ⟨152, "DU/2017/2203"⟩, ⟨154, "DU/2001/627"⟩, ⟨155, "DU/2001/627"⟩, ⟨156, "DU/2018/2161"⟩, ⟨157, "DU/1996/561"⟩, ⟨160, "DU/1999/1255"⟩, ⟨161, "DU/2023/1586"⟩, ⟨161, "DU/2023/2005"⟩, ⟨162, "DU/2023/1720"⟩, ⟨162, "DU/2006/61"⟩, ⟨163, "DU/2023/2005"⟩, ⟨163, "DU/2017/2203"⟩, ⟨164, "DU/2023/1586"⟩, ⟨164, "DU/2018/1716"⟩, ⟨167, "DU/2018/2245"⟩, ⟨168, "DU/2019/2170"⟩, ⟨176, "DU/2023/2760"⟩, ⟨176, "DU/2022/1"⟩, ⟨177, "DU/2023/1672"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2023/984"⟩, ⟨3, "DU/2023/1270"⟩, ⟨5, "DU/2022/2464"⟩, ⟨6, "DU/2023/742"⟩, ⟨25, "DU/2023/973"⟩, ⟨41, "DU/2020/2400"⟩, ⟨80, "DU/2022/1309"⟩, ⟨112, "DU/2022/2561"⟩, ⟨122, "DU/2022/2267"⟩, ⟨122, "DU/2003/1966"⟩, ⟨123, "DU/2023/1400"⟩, ⟨123, "DU/2023/103"⟩, ⟨124, "DU/2003/1966"⟩, ⟨125, "DU/2023/589"⟩, ⟨125, "DU/2023/1393"⟩, ⟨126, "DU/2023/21"⟩, ⟨126, "DU/2023/1786"⟩, ⟨127, "DU/2023/1772"⟩, ⟨153, "DU/2003/1966"⟩, ⟨154, "DU/2024/54"⟩, ⟨156, "DU/2023/1983"⟩, ⟨157, "DU/2023/343"⟩, ⟨160, "DU/2023/2692"⟩, ⟨161, "DU/2022/2267"⟩, ⟨161, "DU/2003/1966"⟩, ⟨162, "DU/2023/21"⟩, ⟨163, "DU/2023/1400"⟩, ⟨164, "DU/2023/904"⟩, ⟨168, "DU/2022/2666"⟩, ⟨176, "DU/2023/759"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_123

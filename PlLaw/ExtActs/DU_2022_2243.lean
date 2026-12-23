import PlLaw.Ext

/-! DU/2022/2243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/290" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1997/348"⟩, ⟨9, "DU/2004/535"⟩, ⟨9, "DU/2009/11"⟩, ⟨11, "DU/2022/2127"⟩, ⟨13, "DU/2004/76"⟩, ⟨13, "DU/1991/350"⟩, ⟨14, "DU/2017/730"⟩, ⟨14, "DU/1997/43"⟩, ⟨27, "DU/2003/873"⟩, ⟨28, "DU/2010/857"⟩, ⟨31, "DU/2004/593"⟩, ⟨32, "DU/2004/593"⟩, ⟨33, "DU/2011/887"⟩, ⟨34, "DU/2017/59"⟩, ⟨35, "DU/2018/1668"⟩, ⟨36, "DU/2011/235"⟩, ⟨37, "DU/1989/155"⟩, ⟨38, "DU/1991/493"⟩, ⟨39, "DU/2019/1818"⟩, ⟨40, "DU/2018/2212"⟩, ⟨41, "DU/1983/173"⟩, ⟨42, "DU/2005/1493"⟩, ⟨43, "DU/1982/210"⟩, ⟨44, "DU/1997/681"⟩, ⟨45, "DU/2021/2490"⟩, ⟨46, "DU/2004/593"⟩, ⟨47, "DU/2004/593"⟩, ⟨48, "DU/2003/1143"⟩, ⟨49, "DU/2003/1143"⟩, ⟨50, "DU/1997/776"⟩, ⟨51, "DU/2003/873"⟩, ⟨52, "DU/2006/651"⟩, ⟨53, "DU/1991/234"⟩, ⟨54, "DU/2010/857"⟩, ⟨55, "DU/1997/724"⟩, ⟨56, "DU/2004/880"⟩, ⟨57, "DU/2022/1700"⟩, ⟨58, "DU/1994/388"⟩, ⟨58, "DU/2001/27"⟩, ⟨63, "DU/2000/1099"⟩, ⟨77, "DU/2005/1538"⟩, ⟨77, "DU/2015/478"⟩, ⟨79, "DU/2018/2538"⟩, ⟨84, "DU/2022/2127"⟩, ⟨85, "DU/2022/2127"⟩, ⟨95, "DU/2000/1099"⟩, ⟨105, "DU/2022/2127"⟩, ⟨126, "DU/2012/1529"⟩, ⟨127, "DU/2002/1204"⟩, ⟨147, "DU/2022/2127"⟩, ⟨148, "DU/2022/2127"⟩, ⟨149, "DU/2022/2127"⟩, ⟨150, "DU/2022/2127"⟩, ⟨151, "DU/2022/2127"⟩, ⟨155, "DU/2022/2127"⟩, ⟨156, "DU/2022/2127"⟩, ⟨157, "DU/2022/2127"⟩, ⟨158, "DU/2022/2127"⟩, ⟨160, "DU/2022/2127"⟩, ⟨163, "DU/2022/2127"⟩, ⟨166, "DU/2022/2127"⟩, ⟨167, "DU/2022/2127"⟩, ⟨168, "DU/2022/2127"⟩, ⟨171, "DU/2022/2127"⟩, ⟨174, "DU/2015/478"⟩, ⟨174, "DU/2016/831"⟩, ⟨179, "DU/2007/331"⟩, ⟨185, "DU/2007/331"⟩, ⟨189, "DU/2007/905"⟩, ⟨226, "DU/2022/2127"⟩, ⟨227, "DU/2022/2127"⟩, ⟨250, "DU/2004/535"⟩, ⟨257, "DU/1997/553"⟩, ⟨257, "DU/2022/2243"⟩, ⟨301, "DU/2022/2127"⟩, ⟨306, "DU/2003/535"⟩, ⟨314, "DU/2020/568"⟩, ⟨321, "DU/1992/86"⟩, ⟨325, "DU/2007/905"⟩, ⟨333, "DU/1960/168"⟩, ⟨336, "DU/2024/859"⟩, ⟨346, "DU/2024/859"⟩, ⟨347, "DU/1997/553"⟩, ⟨356, "DU/2013/21"⟩, ⟨372, "DU/2016/2259"⟩, ⟨373, "DU/2007/331"⟩, ⟨383, "DU/2005/1538"⟩, ⟨385, "DU/2005/1538"⟩, ⟨390, "DU/2005/1538"⟩, ⟨394, "DU/2005/1538"⟩, ⟨402, "DU/1991/350"⟩, ⟨404, "DU/1997/348"⟩, ⟨427, "DU/2005/1538"⟩, ⟨429, "DU/1997/553"⟩, ⟨447, "DU/2024/859"⟩, ⟨481, "DU/1960/168"⟩, ⟨483, "DU/1964/296"⟩, ⟨484, "DU/2018/646"⟩, ⟨495, "DU/1997/553"⟩, ⟨514, "DU/1992/86"⟩, ⟨515, "DU/1992/86"⟩, ⟨515, "DU/1991/350"⟩, ⟨515, "DU/1994/591"⟩, ⟨516, "DU/1992/86"⟩, ⟨516, "DU/1991/350"⟩, ⟨518, "DU/1994/591"⟩, ⟨520, "DU/1992/86"⟩, ⟨521, "DU/1992/86"⟩, ⟨522, "DU/1992/86"⟩, ⟨523, "DU/1992/86"⟩, ⟨527, "DU/2011/981"⟩, ⟨529, "DU/2018/646"⟩, ⟨532, "DU/2007/1379"⟩, ⟨533, "DU/2009/11"⟩, ⟨535, "DU/2000/1037"⟩, ⟨535, "DU/1997/926"⟩, ⟨546, "DU/2022/2687"⟩, ⟨547, "DU/1992/86"⟩, ⟨559, "DU/1997/553"⟩, ⟨562, "DU/2023/1785"⟩, ⟨563, "DU/2023/1785"⟩, ⟨585, "DU/1991/350"⟩, ⟨589, "DU/2007/905"⟩, ⟨595, "DU/2023/1785"⟩, ⟨596, "DU/2023/1785"⟩, ⟨626, "DU/2018/646"⟩, ⟨635, "DU/1960/168"⟩, ⟨637, "DU/1964/296"⟩, ⟨640, "DU/1997/926"⟩, ⟨644, "DU/1966/151"⟩, ⟨647, "DU/2022/2687"⟩, ⟨648, "DU/2022/2687"⟩, ⟨650, "DU/1997/348"⟩, ⟨651, "DU/2020/568"⟩, ⟨655, "DU/2001/627"⟩, ⟨662, "DU/2001/627"⟩, ⟨668, "DU/1960/168"⟩, ⟨675, "DU/2001/627"⟩, ⟨717, "DU/1997/926"⟩, ⟨753, "DU/2025/290"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2243

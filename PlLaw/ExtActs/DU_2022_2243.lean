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
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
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
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1048" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/679" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2241" => .uchylony
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2578" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/311" => .obowiazujacy
  | "DU/2022/854" => .uchylony
  | "DU/2023/1179" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1580" => .uchylony
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/265" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/802" => .uchylony
  | "DU/2023/885" => .uchylony
  | "DU/2024/1047" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/1283" => .uchylony
  | "DU/2024/1288" => .obowiazujacy
  | "DU/2024/1290" => .uchylony
  | "DU/2024/1361" => .uchylony
  | "DU/2024/1383" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1478" => .uchylony
  | "DU/2024/1488" => .uchylony
  | "DU/2024/1491" => .uchylony
  | "DU/2024/1494" => .obowiazujacy
  | "DU/2024/1622" => .obowiazujacy
  | "DU/2024/177" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/190" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/233" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/281" => .uchylony
  | "DU/2024/303" => .uchylony
  | "DU/2024/338" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/558" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/593" => .uchylony
  | "DU/2024/594" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/737" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/794" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/87" => .uchylony
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/910" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | "DU/2024/978" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2022/2243"⟩, ⟨1, "DU/2024/834"⟩, ⟨2, "DU/2024/859"⟩, ⟨4, "DU/2024/834"⟩, ⟨5, "DU/2024/859"⟩, ⟨14, "DU/2024/852"⟩, ⟨14, "DU/2024/1473"⟩, ⟨14, "DU/2023/1598"⟩, ⟨14, "DU/2023/1723"⟩, ⟨14, "DU/2004/535"⟩, ⟨14, "DU/2009/11"⟩, ⟨15, "DU/2024/834"⟩, ⟨15, "DU/2024/859"⟩, ⟨15, "DU/1997/348"⟩, ⟨18, "DU/2024/1288"⟩, ⟨18, "DU/2022/2127"⟩, ⟨20, "DU/2024/232"⟩, ⟨20, "DU/2024/854"⟩, ⟨20, "DU/2024/858"⟩, ⟨20, "DU/2024/859"⟩, ⟨20, "DU/2024/863"⟩, ⟨20, "DU/2004/76"⟩, ⟨20, "DU/1991/350"⟩, ⟨21, "DU/2021/679"⟩, ⟨21, "DU/2017/730"⟩, ⟨21, "DU/1997/43"⟩, ⟨21, "DU/2003/873"⟩, ⟨21, "DU/2010/857"⟩, ⟨22, "DU/2024/742"⟩, ⟨22, "DU/2024/743"⟩, ⟨22, "DU/2024/858"⟩, ⟨22, "DU/2024/854"⟩, ⟨22, "DU/2023/265"⟩, ⟨22, "DU/2019/1818"⟩, ⟨22, "DU/2024/1229"⟩, ⟨22, "DU/2024/1089"⟩, ⟨22, "DU/2024/1165"⟩, ⟨22, "DU/2024/1494"⟩, ⟨22, "DU/2024/1228"⟩, ⟨22, "DU/2023/1688"⟩, ⟨22, "DU/2004/593"⟩, ⟨22, "DU/2011/887"⟩, ⟨22, "DU/2017/59"⟩, ⟨22, "DU/2018/1668"⟩, ⟨22, "DU/2011/235"⟩, ⟨22, "DU/1989/155"⟩, ⟨22, "DU/1991/493"⟩, ⟨22, "DU/2018/2212"⟩, ⟨22, "DU/1983/173"⟩, ⟨22, "DU/2005/1493"⟩, ⟨22, "DU/1982/210"⟩, ⟨22, "DU/1997/681"⟩, ⟨22, "DU/2021/2490"⟩, ⟨22, "DU/2003/1143"⟩, ⟨22, "DU/1997/776"⟩, ⟨22, "DU/2003/873"⟩, ⟨22, "DU/2006/651"⟩, ⟨22, "DU/1991/234"⟩, ⟨22, "DU/2010/857"⟩, ⟨22, "DU/2004/880"⟩, ⟨22, "DU/2022/1700"⟩, ⟨22, "DU/1994/388"⟩, ⟨22, "DU/2001/27"⟩, ⟨27, "DU/2000/1099"⟩, ⟨41, "DU/2024/722"⟩, ⟨41, "DU/2005/1538"⟩, ⟨41, "DU/2015/478"⟩, ⟨43, "DU/2018/2538"⟩, ⟨49, "DU/2022/2127"⟩, ⟨50, "DU/2022/2127"⟩, ⟨57, "DU/2000/1099"⟩, ⟨67, "DU/2022/2127"⟩, ⟨87, "DU/2024/467"⟩, ⟨87, "DU/2024/1222"⟩, ⟨87, "DU/2012/1529"⟩, ⟨88, "DU/2024/1222"⟩, ⟨88, "DU/2002/1204"⟩, ⟨97, "DU/1997/553"⟩, ⟨108, "DU/2022/2127"⟩, ⟨109, "DU/2022/2127"⟩, ⟨110, "DU/2022/2127"⟩, ⟨111, "DU/2022/2127"⟩, ⟨112, "DU/2022/2127"⟩, ⟨116, "DU/2022/2127"⟩, ⟨117, "DU/2022/2127"⟩, ⟨119, "DU/2022/2127"⟩, ⟨120, "DU/2022/2127"⟩, ⟨121, "DU/2022/2127"⟩, ⟨124, "DU/2022/2127"⟩, ⟨127, "DU/2015/478"⟩, ⟨127, "DU/2016/831"⟩, ⟨131, "DU/2024/1237"⟩, ⟨131, "DU/2007/331"⟩, ⟨137, "DU/2007/331"⟩, ⟨140, "DU/2022/311"⟩, ⟨140, "DU/2007/905"⟩, ⟨177, "DU/2022/2127"⟩, ⟨178, "DU/2022/2127"⟩, ⟨201, "DU/2004/535"⟩, ⟨208, "DU/2024/1622"⟩, ⟨208, "DU/1997/553"⟩, ⟨208, "DU/2022/2243"⟩, ⟨250, "DU/2022/2127"⟩, ⟨255, "DU/2024/1222"⟩, ⟨255, "DU/2003/535"⟩, ⟨263, "DU/2020/568"⟩, ⟨269, "DU/2024/232"⟩, ⟨269, "DU/2024/854"⟩, ⟨269, "DU/2024/1222"⟩, ⟨269, "DU/1992/86"⟩, ⟨273, "DU/2007/905"⟩, ⟨281, "DU/1960/168"⟩, ⟨284, "DU/2024/859"⟩, ⟨294, "DU/2024/859"⟩, ⟨295, "DU/1997/553"⟩, ⟨305, "DU/2023/1597"⟩, ⟨305, "DU/2023/1688"⟩, ⟨305, "DU/2023/1852"⟩, ⟨305, "DU/2023/2029"⟩, ⟨305, "DU/2013/21"⟩, ⟨321, "DU/2024/834"⟩, ⟨321, "DU/2016/2259"⟩, ⟨322, "DU/2007/331"⟩, ⟨330, "DU/2005/1538"⟩, ⟨332, "DU/2005/1538"⟩, ⟨337, "DU/2005/1538"⟩, ⟨341, "DU/2005/1538"⟩, ⟨349, "DU/1991/350"⟩, ⟨350, "DU/2022/2127"⟩, ⟨351, "DU/2022/202"⟩, ⟨351, "DU/1997/348"⟩, ⟨374, "DU/2005/1538"⟩, ⟨376, "DU/1997/553"⟩, ⟨394, "DU/2024/859"⟩, ⟨423, "DU/2020/568"⟩, ⟨428, "DU/1960/168"⟩, ⟨430, "DU/1964/296"⟩, ⟨431, "DU/2018/646"⟩, ⟨442, "DU/1997/553"⟩, ⟨455, "DU/1992/86"⟩, ⟨456, "DU/2023/295"⟩, ⟨456, "DU/2023/1598"⟩, ⟨456, "DU/2024/619"⟩, ⟨456, "DU/1992/86"⟩, ⟨456, "DU/1991/350"⟩, ⟨456, "DU/1994/591"⟩, ⟨457, "DU/1992/86"⟩, ⟨457, "DU/1991/350"⟩, ⟨459, "DU/1994/591"⟩, ⟨461, "DU/1992/86"⟩, ⟨462, "DU/1992/86"⟩, ⟨463, "DU/1992/86"⟩, ⟨464, "DU/1992/86"⟩, ⟨468, "DU/2011/981"⟩, ⟨470, "DU/2018/646"⟩, ⟨473, "DU/2007/1379"⟩, ⟨474, "DU/2009/11"⟩, ⟨476, "DU/2024/18"⟩, ⟨476, "DU/2024/96"⟩, ⟨476, "DU/2023/2760"⟩, ⟨476, "DU/2024/879"⟩, ⟨476, "DU/2000/1037"⟩, ⟨476, "DU/1997/926"⟩, ⟨487, "DU/2024/834"⟩, ⟨487, "DU/2024/859"⟩, ⟨487, "DU/2022/2687"⟩, ⟨488, "DU/1992/86"⟩, ⟨500, "DU/1997/553"⟩, ⟨503, "DU/2023/1785"⟩, ⟨504, "DU/2023/1785"⟩, ⟨526, "DU/1991/350"⟩, ⟨530, "DU/2007/905"⟩, ⟨536, "DU/2023/1785"⟩, ⟨537, "DU/2023/1785"⟩, ⟨567, "DU/2018/646"⟩, ⟨576, "DU/1960/168"⟩, ⟨578, "DU/1964/296"⟩, ⟨581, "DU/1997/926"⟩, ⟨585, "DU/2023/2760"⟩, ⟨585, "DU/2024/858"⟩, ⟨585, "DU/2024/859"⟩, ⟨585, "DU/2024/1222"⟩, ⟨585, "DU/2024/1473"⟩, ⟨585, "DU/1966/151"⟩, ⟨588, "DU/2022/2687"⟩, ⟨589, "DU/2022/2687"⟩, ⟨591, "DU/1997/348"⟩, ⟨592, "DU/2020/568"⟩, ⟨597, "DU/2024/834"⟩, ⟨597, "DU/2024/1089"⟩, ⟨597, "DU/2024/1222"⟩, ⟨597, "DU/2001/627"⟩, ⟨604, "DU/2001/627"⟩, ⟨610, "DU/1960/168"⟩, ⟨617, "DU/2001/627"⟩, ⟨626, "DU/1997/553"⟩, ⟨660, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/190"⟩, ⟨14, "DU/2024/361"⟩, ⟨14, "DU/2023/1542"⟩, ⟨15, "DU/2024/266"⟩, ⟨20, "DU/2023/885"⟩, ⟨20, "DU/2024/226"⟩, ⟨21, "DU/2022/2578"⟩, ⟨21, "DU/2024/1491"⟩, ⟨21, "DU/2024/1488"⟩, ⟨22, "DU/2024/1283"⟩, ⟨22, "DU/2024/177"⟩, ⟨22, "DU/2024/737"⟩, ⟨22, "DU/2023/742"⟩, ⟨22, "DU/2024/338"⟩, ⟨22, "DU/2024/87"⟩, ⟨22, "DU/2023/1179"⟩, ⟨22, "DU/2020/164"⟩, ⟨22, "DU/2024/593"⟩, ⟨22, "DU/2024/281"⟩, ⟨22, "DU/2024/233"⟩, ⟨22, "DU/2022/2241"⟩, ⟨22, "DU/2024/44"⟩, ⟨22, "DU/2023/802"⟩, ⟨22, "DU/2022/854"⟩, ⟨22, "DU/2023/1580"⟩, ⟨22, "DU/2024/1478"⟩, ⟨22, "DU/2024/978"⟩, ⟨22, "DU/2021/1048"⟩, ⟨22, "DU/2024/558"⟩, ⟨27, "DU/2024/910"⟩, ⟨41, "DU/2024/1361"⟩, ⟨87, "DU/2023/1640"⟩, ⟨88, "DU/2020/344"⟩, ⟨127, "DU/2024/1361"⟩, ⟨127, "DU/2024/1047"⟩, ⟨131, "DU/2024/594"⟩, ⟨255, "DU/2024/794"⟩, ⟨269, "DU/2023/2805"⟩, ⟨281, "DU/2024/572"⟩, ⟨305, "DU/2023/1587"⟩, ⟨321, "DU/2024/125"⟩, ⟨430, "DU/2023/1550"⟩, ⟨456, "DU/2023/120"⟩, ⟨468, "DU/2024/1290"⟩, ⟨473, "DU/2024/1383"⟩, ⟨476, "DU/2023/2383"⟩, ⟨487, "DU/2024/303"⟩, ⟨585, "DU/2023/2505"⟩, ⟨597, "DU/2024/54"⟩, ⟨610, "DU/2024/1112"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2243

import PlLaw.Ext

/-! DU/2020/568: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_568
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1320" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1180" => .obowiazujacy
  | "DU/2019/1211" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1751" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/50" => .obowiazujacy
  | "DU/2020/190" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2024/1831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨28, "DU/1971/114"⟩, ⟨29, "DU/1982/210"⟩, ⟨35, "DU/1991/350"⟩, ⟨36, "DU/1991/464"⟩, ⟨37, "DU/1992/86"⟩, ⟨38, "DU/1994/388"⟩, ⟨39, "DU/1994/398"⟩, ⟨54, "DU/1994/591"⟩, ⟨55, "DU/1996/492"⟩, ⟨56, "DU/1997/348"⟩, ⟨57, "DU/1997/484"⟩, ⟨65, "DU/1997/553"⟩, ⟨68, "DU/1997/555"⟩, ⟨72, "DU/1997/557"⟩, ⟨75, "DU/1997/602"⟩, ⟨78, "DU/1997/776"⟩, ⟨96, "DU/1997/777"⟩, ⟨97, "DU/1997/884"⟩, ⟨98, "DU/1997/926"⟩, ⟨102, "DU/1997/938"⟩, ⟨105, "DU/1998/887"⟩, ⟨110, "DU/1998/930"⟩, ⟨111, "DU/1998/1118"⟩, ⟨118, "DU/1999/636"⟩, ⟨119, "DU/1999/930"⟩, ⟨120, "DU/2000/1037"⟩, ⟨134, "DU/2000/1321"⟩, ⟨135, "DU/2001/636"⟩, ⟨139, "DU/2002/1269"⟩, ⟨140, "DU/2004/535"⟩, ⟨145, "DU/2005/565"⟩, ⟨148, "DU/2005/1111"⟩, ⟨151, "DU/2005/1538"⟩, ⟨152, "DU/2006/1119"⟩, ⟨153, "DU/2008/730"⟩, ⟨168, "DU/2009/1240"⟩, ⟨171, "DU/2010/523"⟩, ⟨172, "DU/2011/112"⟩, ⟨207, "DU/2011/235"⟩, ⟨208, "DU/2013/21"⟩, ⟨211, "DU/2013/1635"⟩, ⟨212, "DU/2014/1146"⟩, ⟨213, "DU/2015/478"⟩, ⟨225, "DU/2015/1240"⟩, ⟨226, "DU/2016/1155"⟩, ⟨230, "DU/2016/1947"⟩, ⟨237, "DU/2017/1089"⟩, ⟨238, "DU/2017/2361"⟩, ⟨239, "DU/2018/317"⟩, ⟨240, "DU/2018/723"⟩, ⟨241, "DU/2018/1716"⟩, ⟨242, "DU/2018/2215"⟩, ⟨243, "DU/2019/50"⟩, ⟨251, "DU/2019/1180"⟩, ⟨252, "DU/2019/1211"⟩, ⟨256, "DU/2019/1520"⟩, ⟨264, "DU/2019/1532"⟩, ⟨269, "DU/2019/1556"⟩, ⟨275, "DU/2019/1579"⟩, ⟨276, "DU/2019/1495"⟩, ⟨279, "DU/2019/1751"⟩, ⟨291, "DU/2020/190"⟩, ⟨293, "DU/2020/374"⟩, ⟨295, "DU/1997/943"⟩, ⟨297, "DU/2009/1240"⟩, ⟨298, "DU/2009/1240"⟩, ⟨301, "DU/2009/1240"⟩, ⟨303, "DU/2022/2243"⟩, ⟨304, "DU/2022/2687"⟩, ⟨305, "DU/2015/1223"⟩, ⟨305, "DU/2019/1532"⟩, ⟨306, "DU/2022/2687"⟩, ⟨307, "DU/2022/2687"⟩, ⟨316, "DU/2022/1692"⟩, ⟨317, "DU/2022/1967"⟩, ⟨318, "DU/2022/2127"⟩, ⟨319, "DU/2022/2236"⟩, ⟨321, "DU/2022/2687"⟩, ⟨322, "DU/2007/905"⟩, ⟨322, "DU/2018/2538"⟩, ⟨326, "DU/2018/2538"⟩, ⟨327, "DU/2022/2687"⟩, ⟨328, "DU/2022/2687"⟩, ⟨329, "DU/2018/2538"⟩, ⟨330, "DU/2022/2687"⟩, ⟨331, "DU/2022/2687"⟩, ⟨332, "DU/2022/2687"⟩, ⟨333, "DU/2024/1831"⟩, ⟨337, "DU/2008/1570"⟩, ⟨338, "DU/2008/1570"⟩, ⟨341, "DU/2009/1240"⟩, ⟨342, "DU/2009/1240"⟩, ⟨346, "DU/2009/1240"⟩, ⟨346, "DU/2020/374"⟩, ⟨347, "DU/2009/1240"⟩, ⟨348, "DU/2009/1240"⟩, ⟨351, "DU/2009/1240"⟩, ⟨372, "DU/1997/943"⟩, ⟨374, "DU/1991/493"⟩, ⟨374, "DU/2003/873"⟩, ⟨374, "DU/2018/646"⟩, ⟨376, "DU/2017/59"⟩, ⟨379, "DU/2017/59"⟩, ⟨380, "DU/2011/814"⟩, ⟨387, "DU/1997/943"⟩, ⟨389, "DU/1997/348"⟩, ⟨390, "DU/1997/348"⟩, ⟨398, "DU/2009/1240"⟩, ⟨406, "DU/2009/1240"⟩, ⟨424, "DU/2009/1240"⟩, ⟨430, "DU/1997/484"⟩, ⟨435, "DU/1994/627"⟩, ⟨437, "DU/2019/2019"⟩, ⟨443, "DU/2009/1240"⟩, ⟨455, "DU/2020/374"⟩, ⟨461, "DU/2009/1240"⟩, ⟨472, "DU/1997/484"⟩, ⟨475, "DU/1997/484"⟩, ⟨477, "DU/1994/627"⟩, ⟨496, "DU/2020/374"⟩, ⟨538, "DU/2020/374"⟩, ⟨539, "DU/1997/776"⟩, ⟨540, "DU/2020/374"⟩, ⟨543, "DU/2015/478"⟩, ⟨544, "DU/2015/478"⟩, ⟨547, "DU/2018/317"⟩, ⟨548, "DU/2018/317"⟩, ⟨549, "DU/2018/317"⟩, ⟨550, "DU/1994/398"⟩, ⟨551, "DU/2017/1089"⟩, ⟨552, "DU/1999/636"⟩, ⟨555, "DU/1982/210"⟩, ⟨555, "DU/1994/388"⟩, ⟨557, "DU/1997/557"⟩, ⟨559, "DU/1997/776"⟩, ⟨560, "DU/1997/776"⟩, ⟨561, "DU/1997/776"⟩, ⟨563, "DU/1997/776"⟩, ⟨563, "DU/2004/535"⟩, ⟨578, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨136, "DU/2001/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_568

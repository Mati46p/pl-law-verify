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
  | "DU/2013/628" => .obowiazujacy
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
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1751" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/50" => .obowiazujacy
  | "DU/2020/190" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2024/1831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨1, "DU/1971/114"⟩, ⟨1, "DU/1992/86"⟩, ⟨1, "DU/1994/591"⟩, ⟨1, "DU/1997/553"⟩, ⟨1, "DU/1997/776"⟩, ⟨1, "DU/1997/926"⟩, ⟨1, "DU/1998/1118"⟩, ⟨1, "DU/1999/930"⟩, ⟨1, "DU/2004/535"⟩, ⟨1, "DU/2005/1538"⟩, ⟨1, "DU/2009/1240"⟩, ⟨1, "DU/2013/21"⟩, ⟨1, "DU/2015/478"⟩, ⟨1, "DU/2016/1947"⟩, ⟨22, "DU/1997/776"⟩, ⟨28, "DU/1971/114"⟩, ⟨29, "DU/1982/210"⟩, ⟨35, "DU/1991/350"⟩, ⟨36, "DU/1991/464"⟩, ⟨37, "DU/1992/86"⟩, ⟨38, "DU/1994/388"⟩, ⟨39, "DU/1994/398"⟩, ⟨54, "DU/1994/591"⟩, ⟨55, "DU/1996/492"⟩, ⟨56, "DU/1997/348"⟩, ⟨57, "DU/1997/484"⟩, ⟨65, "DU/1997/553"⟩, ⟨68, "DU/1997/555"⟩, ⟨72, "DU/1997/557"⟩, ⟨75, "DU/1997/602"⟩, ⟨78, "DU/1997/776"⟩, ⟨80, "DU/1997/602"⟩, ⟨93, "DU/1994/388"⟩, ⟨93, "DU/2019/1696"⟩, ⟨96, "DU/1997/777"⟩, ⟨97, "DU/1997/884"⟩, ⟨98, "DU/1997/926"⟩, ⟨102, "DU/1997/938"⟩, ⟨105, "DU/1998/887"⟩, ⟨110, "DU/1998/930"⟩, ⟨111, "DU/1998/1118"⟩, ⟨112, "DU/2020/374"⟩, ⟨118, "DU/1999/636"⟩, ⟨119, "DU/1999/930"⟩, ⟨119, "DU/1997/926"⟩, ⟨120, "DU/2000/1037"⟩, ⟨134, "DU/2000/1321"⟩, ⟨135, "DU/2001/636"⟩, ⟨139, "DU/2002/1269"⟩, ⟨140, "DU/2004/535"⟩, ⟨145, "DU/2005/565"⟩, ⟨148, "DU/2005/1111"⟩, ⟨151, "DU/2005/1538"⟩, ⟨151, "DU/1994/627"⟩, ⟨151, "DU/2020/568"⟩, ⟨151, "DU/1997/484"⟩, ⟨152, "DU/2006/1119"⟩, ⟨153, "DU/2008/730"⟩, ⟨169, "DU/2009/1240"⟩, ⟨172, "DU/2010/523"⟩, ⟨172, "DU/2013/628"⟩, ⟨173, "DU/2011/112"⟩, ⟨208, "DU/2011/235"⟩, ⟨209, "DU/2013/21"⟩, ⟨212, "DU/2013/1635"⟩, ⟨213, "DU/2014/1146"⟩, ⟨214, "DU/2015/478"⟩, ⟨226, "DU/2015/1240"⟩, ⟨227, "DU/2016/1155"⟩, ⟨231, "DU/2016/1947"⟩, ⟨238, "DU/2017/1089"⟩, ⟨239, "DU/2017/2361"⟩, ⟨240, "DU/2018/317"⟩, ⟨241, "DU/2018/723"⟩, ⟨242, "DU/2018/1716"⟩, ⟨243, "DU/2018/2215"⟩, ⟨244, "DU/2019/50"⟩, ⟨252, "DU/2019/1180"⟩, ⟨253, "DU/2019/1211"⟩, ⟨257, "DU/2019/1520"⟩, ⟨265, "DU/2019/1532"⟩, ⟨270, "DU/2019/1556"⟩, ⟨276, "DU/2019/1579"⟩, ⟨277, "DU/2019/1495"⟩, ⟨280, "DU/2019/1751"⟩, ⟨292, "DU/2020/190"⟩, ⟨294, "DU/2020/374"⟩, ⟨296, "DU/1997/943"⟩, ⟨298, "DU/2009/1240"⟩, ⟨299, "DU/2009/1240"⟩, ⟨302, "DU/2009/1240"⟩, ⟨304, "DU/2022/2243"⟩, ⟨305, "DU/2022/2687"⟩, ⟨306, "DU/2015/1223"⟩, ⟨306, "DU/2019/1532"⟩, ⟨307, "DU/2022/2687"⟩, ⟨308, "DU/2022/2687"⟩, ⟨317, "DU/2022/1692"⟩, ⟨318, "DU/2022/1967"⟩, ⟨319, "DU/2022/2127"⟩, ⟨320, "DU/2022/2236"⟩, ⟨322, "DU/2022/2687"⟩, ⟨323, "DU/2007/905"⟩, ⟨323, "DU/2018/2538"⟩, ⟨328, "DU/2018/2538"⟩, ⟨329, "DU/2022/2687"⟩, ⟨330, "DU/2022/2687"⟩, ⟨332, "DU/2018/2538"⟩, ⟨333, "DU/2022/2687"⟩, ⟨334, "DU/2022/2687"⟩, ⟨336, "DU/2022/2687"⟩, ⟨337, "DU/2024/1831"⟩, ⟨341, "DU/2008/1570"⟩, ⟨342, "DU/2008/1570"⟩, ⟨345, "DU/2009/1240"⟩, ⟨346, "DU/2009/1240"⟩, ⟨350, "DU/2009/1240"⟩, ⟨350, "DU/2020/374"⟩, ⟨351, "DU/2009/1240"⟩, ⟨352, "DU/2009/1240"⟩, ⟨356, "DU/2009/1240"⟩, ⟨377, "DU/1997/943"⟩, ⟨379, "DU/1991/493"⟩, ⟨379, "DU/2003/873"⟩, ⟨379, "DU/2018/646"⟩, ⟨381, "DU/2017/59"⟩, ⟨384, "DU/2017/59"⟩, ⟨385, "DU/2011/814"⟩, ⟨393, "DU/1997/943"⟩, ⟨395, "DU/1997/348"⟩, ⟨396, "DU/1997/348"⟩, ⟨404, "DU/2009/1240"⟩, ⟨412, "DU/2009/1240"⟩, ⟨430, "DU/2009/1240"⟩, ⟨436, "DU/1997/484"⟩, ⟨441, "DU/1994/627"⟩, ⟨443, "DU/2019/2019"⟩, ⟨450, "DU/2009/1240"⟩, ⟨462, "DU/2020/374"⟩, ⟨468, "DU/2009/1240"⟩, ⟨479, "DU/1997/484"⟩, ⟨482, "DU/1997/484"⟩, ⟨484, "DU/1994/627"⟩, ⟨503, "DU/2020/374"⟩, ⟨544, "DU/2020/374"⟩, ⟨545, "DU/1997/776"⟩, ⟨546, "DU/2020/374"⟩, ⟨549, "DU/2015/478"⟩, ⟨550, "DU/2015/478"⟩, ⟨553, "DU/2018/317"⟩, ⟨554, "DU/2018/317"⟩, ⟨555, "DU/2018/317"⟩, ⟨556, "DU/1994/398"⟩, ⟨557, "DU/2017/1089"⟩, ⟨558, "DU/1999/636"⟩, ⟨561, "DU/1982/210"⟩, ⟨561, "DU/1994/388"⟩, ⟨563, "DU/1997/557"⟩, ⟨565, "DU/1997/776"⟩, ⟨566, "DU/1997/776"⟩, ⟨568, "DU/1997/776"⟩, ⟨568, "DU/2004/535"⟩, ⟨583, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/1320"⟩, ⟨136, "DU/2001/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_568

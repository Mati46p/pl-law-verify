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
  | "DU/2002/1204" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨1, "DU/1971/114"⟩, ⟨1, "DU/1992/86"⟩, ⟨1, "DU/1994/591"⟩, ⟨1, "DU/1997/553"⟩, ⟨1, "DU/1997/776"⟩, ⟨1, "DU/1997/926"⟩, ⟨1, "DU/1998/1118"⟩, ⟨1, "DU/1999/930"⟩, ⟨1, "DU/2004/535"⟩, ⟨1, "DU/2005/1538"⟩, ⟨1, "DU/2009/1240"⟩, ⟨1, "DU/2013/21"⟩, ⟨1, "DU/2015/478"⟩, ⟨1, "DU/2016/1947"⟩, ⟨22, "DU/1997/776"⟩, ⟨28, "DU/1971/114"⟩, ⟨29, "DU/1982/210"⟩, ⟨35, "DU/1991/350"⟩, ⟨36, "DU/1991/464"⟩, ⟨37, "DU/1992/86"⟩, ⟨38, "DU/1994/388"⟩, ⟨39, "DU/1994/398"⟩, ⟨54, "DU/1994/591"⟩, ⟨55, "DU/1996/492"⟩, ⟨56, "DU/1997/348"⟩, ⟨57, "DU/1997/484"⟩, ⟨65, "DU/1997/553"⟩, ⟨68, "DU/1997/555"⟩, ⟨72, "DU/1997/557"⟩, ⟨75, "DU/1997/602"⟩, ⟨78, "DU/1997/776"⟩, ⟨80, "DU/1997/602"⟩, ⟨93, "DU/1994/388"⟩, ⟨93, "DU/2019/1696"⟩, ⟨96, "DU/1997/777"⟩, ⟨97, "DU/1997/884"⟩, ⟨98, "DU/1997/926"⟩, ⟨102, "DU/1997/938"⟩, ⟨105, "DU/1998/887"⟩, ⟨110, "DU/1998/930"⟩, ⟨111, "DU/1998/1118"⟩, ⟨112, "DU/2020/374"⟩, ⟨118, "DU/1999/636"⟩, ⟨119, "DU/1999/930"⟩, ⟨119, "DU/1997/926"⟩, ⟨120, "DU/2000/1037"⟩, ⟨134, "DU/2000/1321"⟩, ⟨135, "DU/2001/636"⟩, ⟨138, "DU/2002/1204"⟩, ⟨143, "DU/2002/1269"⟩, ⟨144, "DU/2004/535"⟩, ⟨149, "DU/2005/565"⟩, ⟨152, "DU/2005/1111"⟩, ⟨155, "DU/2005/1538"⟩, ⟨155, "DU/1994/627"⟩, ⟨155, "DU/2020/568"⟩, ⟨155, "DU/1997/484"⟩, ⟨156, "DU/2006/1119"⟩, ⟨157, "DU/2008/730"⟩, ⟨173, "DU/2009/1240"⟩, ⟨176, "DU/2010/523"⟩, ⟨176, "DU/2013/628"⟩, ⟨177, "DU/2011/112"⟩, ⟨212, "DU/2011/235"⟩, ⟨213, "DU/2013/21"⟩, ⟨216, "DU/2013/1635"⟩, ⟨218, "DU/2014/1146"⟩, ⟨219, "DU/2015/478"⟩, ⟨231, "DU/2015/1240"⟩, ⟨232, "DU/2016/1155"⟩, ⟨236, "DU/2016/1947"⟩, ⟨243, "DU/2017/1089"⟩, ⟨244, "DU/2017/2361"⟩, ⟨245, "DU/2018/317"⟩, ⟨246, "DU/2018/723"⟩, ⟨247, "DU/2018/1716"⟩, ⟨248, "DU/2018/2215"⟩, ⟨249, "DU/2019/50"⟩, ⟨257, "DU/2019/1180"⟩, ⟨258, "DU/2019/1211"⟩, ⟨262, "DU/2019/1520"⟩, ⟨270, "DU/2019/1532"⟩, ⟨275, "DU/2019/1556"⟩, ⟨281, "DU/2019/1579"⟩, ⟨282, "DU/2019/1495"⟩, ⟨285, "DU/2019/1751"⟩, ⟨297, "DU/2020/190"⟩, ⟨299, "DU/2020/374"⟩, ⟨301, "DU/1997/943"⟩, ⟨303, "DU/2009/1240"⟩, ⟨304, "DU/2009/1240"⟩, ⟨307, "DU/2009/1240"⟩, ⟨309, "DU/2022/2243"⟩, ⟨310, "DU/2022/2687"⟩, ⟨311, "DU/2015/1223"⟩, ⟨311, "DU/2019/1532"⟩, ⟨312, "DU/2022/2687"⟩, ⟨313, "DU/2022/2687"⟩, ⟨322, "DU/2022/1692"⟩, ⟨323, "DU/2022/1967"⟩, ⟨324, "DU/2022/2127"⟩, ⟨325, "DU/2022/2236"⟩, ⟨327, "DU/2022/2687"⟩, ⟨328, "DU/2007/905"⟩, ⟨328, "DU/2018/2538"⟩, ⟨333, "DU/2018/2538"⟩, ⟨334, "DU/2022/2687"⟩, ⟨335, "DU/2022/2687"⟩, ⟨337, "DU/2018/2538"⟩, ⟨338, "DU/2022/2687"⟩, ⟨339, "DU/2022/2687"⟩, ⟨341, "DU/2022/2687"⟩, ⟨342, "DU/2024/1831"⟩, ⟨346, "DU/2008/1570"⟩, ⟨347, "DU/2008/1570"⟩, ⟨350, "DU/2009/1240"⟩, ⟨351, "DU/2009/1240"⟩, ⟨355, "DU/2009/1240"⟩, ⟨355, "DU/2020/374"⟩, ⟨356, "DU/2009/1240"⟩, ⟨357, "DU/2009/1240"⟩, ⟨361, "DU/2009/1240"⟩, ⟨382, "DU/1997/943"⟩, ⟨384, "DU/1991/493"⟩, ⟨384, "DU/2003/873"⟩, ⟨384, "DU/2018/646"⟩, ⟨386, "DU/2017/59"⟩, ⟨389, "DU/2017/59"⟩, ⟨390, "DU/2011/814"⟩, ⟨398, "DU/1997/943"⟩, ⟨400, "DU/1997/348"⟩, ⟨401, "DU/1997/348"⟩, ⟨409, "DU/2009/1240"⟩, ⟨417, "DU/2009/1240"⟩, ⟨435, "DU/2009/1240"⟩, ⟨441, "DU/1997/484"⟩, ⟨446, "DU/1994/627"⟩, ⟨448, "DU/2019/2019"⟩, ⟨455, "DU/2009/1240"⟩, ⟨467, "DU/2020/374"⟩, ⟨473, "DU/2009/1240"⟩, ⟨484, "DU/1997/484"⟩, ⟨487, "DU/1997/484"⟩, ⟨489, "DU/1994/627"⟩, ⟨508, "DU/2020/374"⟩, ⟨549, "DU/2020/374"⟩, ⟨550, "DU/1997/776"⟩, ⟨551, "DU/2020/374"⟩, ⟨554, "DU/2015/478"⟩, ⟨555, "DU/2015/478"⟩, ⟨558, "DU/2018/317"⟩, ⟨559, "DU/2018/317"⟩, ⟨560, "DU/2018/317"⟩, ⟨561, "DU/1994/398"⟩, ⟨562, "DU/2017/1089"⟩, ⟨563, "DU/1999/636"⟩, ⟨566, "DU/1982/210"⟩, ⟨566, "DU/1994/388"⟩, ⟨568, "DU/1997/557"⟩, ⟨570, "DU/1997/776"⟩, ⟨571, "DU/1997/776"⟩, ⟨573, "DU/1997/776"⟩, ⟨573, "DU/2004/535"⟩, ⟨588, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/1320"⟩, ⟨140, "DU/2001/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_568

import PlLaw.Ext

/-! DU/2024/1473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | "DU/2024/1165" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨20, "DU/2018/646"⟩, ⟨37, "DU/1991/351"⟩, ⟨37, "DU/2021/2490"⟩, ⟨38, "DU/2003/873"⟩, ⟨38, "DU/2009/1240"⟩, ⟨39, "DU/2006/1658"⟩, ⟨45, "DU/1994/414"⟩, ⟨47, "DU/1966/151"⟩, ⟨48, "DU/1983/207"⟩, ⟨48, "DU/2023/1369"⟩, ⟨49, "DU/1990/179"⟩, ⟨49, "DU/2008/1570"⟩, ⟨50, "DU/1990/462"⟩, ⟨50, "DU/2008/1570"⟩, ⟨51, "DU/1991/400"⟩, ⟨51, "DU/2008/1570"⟩, ⟨52, "DU/1991/425"⟩, ⟨53, "DU/1991/444"⟩, ⟨56, "DU/1996/492"⟩, ⟨57, "DU/2001/906"⟩, ⟨64, "DU/2001/627"⟩, ⟨65, "DU/2001/627"⟩, ⟨75, "DU/2002/1922"⟩, ⟨76, "DU/2011/1385"⟩, ⟨77, "DU/2011/1385"⟩, ⟨78, "DU/2004/535"⟩, ⟨81, "DU/2007/590"⟩, ⟨90, "DU/2008/1459"⟩, ⟨94, "DU/2011/1385"⟩, ⟨96, "DU/2009/1540"⟩, ⟨96, "DU/2002/558"⟩, ⟨97, "DU/2017/1566"⟩, ⟨98, "DU/2018/756"⟩, ⟨98, "DU/1964/93"⟩, ⟨101, "DU/2018/2161"⟩, ⟨112, "DU/2011/1385"⟩, ⟨114, "DU/2019/1635"⟩, ⟨127, "DU/2020/374"⟩, ⟨128, "DU/2009/1540"⟩, ⟨129, "DU/2017/2361"⟩, ⟨130, "DU/2022/2463"⟩, ⟨131, "DU/2023/203"⟩, ⟨132, "DU/2023/1369"⟩, ⟨143, "DU/2017/59"⟩, ⟨147, "DU/2009/1240"⟩, ⟨150, "DU/2009/1240"⟩, ⟨151, "DU/2009/1240"⟩, ⟨152, "DU/2011/814"⟩, ⟨163, "DU/2017/59"⟩, ⟨164, "DU/1994/414"⟩, ⟨167, "DU/2017/59"⟩, ⟨168, "DU/1991/425"⟩, ⟨175, "DU/2017/59"⟩, ⟨177, "DU/2017/59"⟩, ⟨179, "DU/2019/2019"⟩, ⟨185, "DU/2019/2019"⟩, ⟨193, "DU/2018/1716"⟩, ⟨196, "DU/2018/1716"⟩, ⟨199, "DU/1997/741"⟩, ⟨201, "DU/2018/646"⟩, ⟨201, "DU/2003/873"⟩, ⟨201, "DU/2004/1291"⟩, ⟨204, "DU/2004/1291"⟩, ⟨206, "DU/1997/741"⟩, ⟨208, "DU/1997/741"⟩, ⟨210, "DU/1997/741"⟩, ⟨211, "DU/2009/1240"⟩, ⟨213, "DU/2009/1240"⟩, ⟨215, "DU/2006/1844"⟩, ⟨217, "DU/2009/1540"⟩, ⟨219, "DU/2002/558"⟩, ⟨223, "DU/2017/59"⟩, ⟨225, "DU/2017/59"⟩, ⟨226, "DU/2017/59"⟩, ⟨227, "DU/2017/59"⟩, ⟨229, "DU/2017/59"⟩, ⟨254, "DU/2016/195"⟩, ⟨260, "DU/2010/618"⟩, ⟨261, "DU/2007/1033"⟩, ⟨264, "DU/1997/553"⟩, ⟨266, "DU/1991/24"⟩, ⟨267, "DU/1991/24"⟩, ⟨268, "DU/2009/1240"⟩, ⟨278, "DU/2003/1568"⟩, ⟨279, "DU/2003/1568"⟩, ⟨281, "DU/2003/1568"⟩, ⟨283, "DU/2003/1568"⟩, ⟨284, "DU/2003/1568"⟩, ⟨285, "DU/2003/1568"⟩, ⟨286, "DU/2003/1568"⟩, ⟨288, "DU/1960/168"⟩, ⟨289, "DU/1960/168"⟩, ⟨292, "DU/1991/350"⟩, ⟨296, "DU/2003/1568"⟩, ⟨300, "DU/2018/2161"⟩, ⟨302, "DU/2018/2161"⟩, ⟨303, "DU/2018/2161"⟩, ⟨304, "DU/2018/2161"⟩, ⟨306, "DU/1997/602"⟩, ⟨310, "DU/1997/602"⟩, ⟨311, "DU/1997/602"⟩, ⟨313, "DU/1997/776"⟩, ⟨315, "DU/1997/776"⟩, ⟨317, "DU/1997/602"⟩, ⟨318, "DU/2024/1165"⟩, ⟨322, "DU/2009/1240"⟩, ⟨325, "DU/2009/1240"⟩, ⟨326, "DU/2009/1240"⟩, ⟨329, "DU/2001/1371"⟩, ⟨332, "DU/2001/1371"⟩, ⟨339, "DU/2003/1143"⟩, ⟨340, "DU/2003/1143"⟩, ⟨341, "DU/2003/1143"⟩, ⟨342, "DU/2003/1143"⟩, ⟨345, "DU/2002/1204"⟩, ⟨350, "DU/2003/1143"⟩, ⟨358, "DU/2003/1143"⟩, ⟨361, "DU/2006/651"⟩, ⟨362, "DU/2022/1812"⟩, ⟨364, "DU/2022/1812"⟩, ⟨364, "DU/2009/1240"⟩, ⟨390, "DU/2008/1227"⟩, ⟨394, "DU/2008/1227"⟩, ⟨395, "DU/2008/1227"⟩, ⟨396, "DU/2017/1566"⟩, ⟨397, "DU/2004/880"⟩, ⟨398, "DU/2004/880"⟩, ⟨399, "DU/2004/880"⟩, ⟨400, "DU/2004/880"⟩, ⟨401, "DU/2004/880"⟩, ⟨408, "DU/2017/1566"⟩, ⟨410, "DU/2008/1227"⟩, ⟨411, "DU/1960/168"⟩, ⟨414, "DU/2009/1240"⟩, ⟨415, "DU/2009/1240"⟩, ⟨417, "DU/2018/1668"⟩, ⟨419, "DU/2000/580"⟩, ⟨419, "DU/2016/862"⟩, ⟨419, "DU/2017/59"⟩, ⟨420, "DU/2017/59"⟩, ⟨423, "DU/2017/59"⟩, ⟨426, "DU/2017/2203"⟩, ⟨432, "DU/2019/1818"⟩, ⟨432, "DU/2003/1143"⟩, ⟨435, "DU/2019/1818"⟩, ⟨459, "DU/2004/593"⟩, ⟨461, "DU/2004/593"⟩, ⟨466, "DU/2004/593"⟩, ⟨467, "DU/2019/1818"⟩, ⟨471, "DU/1960/168"⟩, ⟨473, "DU/2004/593"⟩, ⟨473, "DU/1960/168"⟩, ⟨477, "DU/1974/141"⟩, ⟨480, "DU/2002/1679"⟩, ⟨482, "DU/2009/1240"⟩, ⟨484, "DU/2017/2203"⟩, ⟨484, "DU/2017/59"⟩, ⟨485, "DU/2017/2203"⟩, ⟨487, "DU/2017/2203"⟩, ⟨488, "DU/2001/1198"⟩, ⟨490, "DU/1996/622"⟩, ⟨491, "DU/1996/622"⟩, ⟨494, "DU/2004/593"⟩, ⟨569, "DU/1966/151"⟩, ⟨569, "DU/1991/400"⟩, ⟨569, "DU/2001/906"⟩, ⟨569, "DU/2004/535"⟩, ⟨569, "DU/2009/1540"⟩, ⟨569, "DU/2018/2161"⟩, ⟨569, "DU/2020/374"⟩, ⟨569, "DU/2022/2463"⟩, ⟨569, "DU/2023/1369"⟩, ⟨569, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨428, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1473

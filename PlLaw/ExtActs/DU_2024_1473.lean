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
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨37, "DU/1991/351"⟩, ⟨37, "DU/2021/2490"⟩, ⟨47, "DU/1966/151"⟩, ⟨48, "DU/1983/207"⟩, ⟨49, "DU/1990/179"⟩, ⟨50, "DU/1990/462"⟩, ⟨51, "DU/1991/400"⟩, ⟨52, "DU/1991/425"⟩, ⟨53, "DU/1991/444"⟩, ⟨56, "DU/1996/492"⟩, ⟨57, "DU/2001/906"⟩, ⟨71, "DU/2002/1922"⟩, ⟨74, "DU/2004/535"⟩, ⟨77, "DU/2007/590"⟩, ⟨82, "DU/2008/1459"⟩, ⟨88, "DU/2009/1540"⟩, ⟨89, "DU/2017/1566"⟩, ⟨90, "DU/2018/756"⟩, ⟨90, "DU/1964/93"⟩, ⟨93, "DU/2018/2161"⟩, ⟨106, "DU/2019/1635"⟩, ⟨119, "DU/2020/374"⟩, ⟨122, "DU/2022/2463"⟩, ⟨123, "DU/2023/203"⟩, ⟨124, "DU/2023/1369"⟩, ⟨139, "DU/2009/1240"⟩, ⟨143, "DU/2009/1240"⟩, ⟨144, "DU/2009/1240"⟩, ⟨145, "DU/2011/814"⟩, ⟨157, "DU/2017/59"⟩, ⟨158, "DU/1994/414"⟩, ⟨161, "DU/2017/59"⟩, ⟨162, "DU/1991/425"⟩, ⟨169, "DU/2017/59"⟩, ⟨171, "DU/2017/59"⟩, ⟨173, "DU/2019/2019"⟩, ⟨179, "DU/2019/2019"⟩, ⟨188, "DU/2018/1716"⟩, ⟨191, "DU/2018/1716"⟩, ⟨195, "DU/1997/741"⟩, ⟨196, "DU/1997/741"⟩, ⟨198, "DU/2018/646"⟩, ⟨198, "DU/2003/873"⟩, ⟨198, "DU/2004/1291"⟩, ⟨201, "DU/2004/1291"⟩, ⟨203, "DU/1997/741"⟩, ⟨205, "DU/1997/741"⟩, ⟨207, "DU/1997/741"⟩, ⟨208, "DU/2009/1240"⟩, ⟨210, "DU/2009/1240"⟩, ⟨212, "DU/2006/1844"⟩, ⟨214, "DU/2009/1540"⟩, ⟨217, "DU/2002/558"⟩, ⟨218, "DU/2002/558"⟩, ⟨221, "DU/2017/59"⟩, ⟨223, "DU/2017/59"⟩, ⟨224, "DU/2017/59"⟩, ⟨225, "DU/2017/59"⟩, ⟨226, "DU/2017/59"⟩, ⟨251, "DU/2016/195"⟩, ⟨257, "DU/2010/618"⟩, ⟨258, "DU/2007/1033"⟩, ⟨261, "DU/1997/553"⟩, ⟨263, "DU/1991/24"⟩, ⟨264, "DU/1991/24"⟩, ⟨265, "DU/2009/1240"⟩, ⟨275, "DU/2003/1568"⟩, ⟨276, "DU/2003/1568"⟩, ⟨278, "DU/2003/1568"⟩, ⟨280, "DU/2003/1568"⟩, ⟨281, "DU/2003/1568"⟩, ⟨282, "DU/2003/1568"⟩, ⟨283, "DU/2003/1568"⟩, ⟨285, "DU/1960/168"⟩, ⟨286, "DU/1960/168"⟩, ⟨289, "DU/1991/350"⟩, ⟨292, "DU/2003/1568"⟩, ⟨296, "DU/2018/2161"⟩, ⟨298, "DU/2018/2161"⟩, ⟨299, "DU/2018/2161"⟩, ⟨300, "DU/2018/2161"⟩, ⟨302, "DU/1997/602"⟩, ⟨306, "DU/1997/602"⟩, ⟨307, "DU/1997/602"⟩, ⟨309, "DU/1997/776"⟩, ⟨311, "DU/1997/776"⟩, ⟨314, "DU/1997/602"⟩, ⟨315, "DU/2024/1165"⟩, ⟨319, "DU/2009/1240"⟩, ⟨323, "DU/2009/1240"⟩, ⟨324, "DU/2009/1240"⟩, ⟨328, "DU/2001/1371"⟩, ⟨331, "DU/2001/1371"⟩, ⟨337, "DU/2003/1143"⟩, ⟨338, "DU/2003/1143"⟩, ⟨339, "DU/2003/1143"⟩, ⟨340, "DU/2003/1143"⟩, ⟨343, "DU/2002/1204"⟩, ⟨349, "DU/2003/1143"⟩, ⟨357, "DU/2003/1143"⟩, ⟨360, "DU/2006/651"⟩, ⟨361, "DU/2022/1812"⟩, ⟨363, "DU/2022/1812"⟩, ⟨363, "DU/2009/1240"⟩, ⟨389, "DU/2008/1227"⟩, ⟨393, "DU/2008/1227"⟩, ⟨394, "DU/2008/1227"⟩, ⟨395, "DU/2017/1566"⟩, ⟨396, "DU/2004/880"⟩, ⟨397, "DU/2004/880"⟩, ⟨398, "DU/2004/880"⟩, ⟨399, "DU/2004/880"⟩, ⟨400, "DU/2004/880"⟩, ⟨407, "DU/2017/1566"⟩, ⟨409, "DU/2008/1227"⟩, ⟨410, "DU/1960/168"⟩, ⟨413, "DU/2009/1240"⟩, ⟨414, "DU/2009/1240"⟩, ⟨416, "DU/2018/1668"⟩, ⟨418, "DU/2000/580"⟩, ⟨418, "DU/2016/862"⟩, ⟨418, "DU/2017/59"⟩, ⟨419, "DU/2016/862"⟩, ⟨419, "DU/2017/59"⟩, ⟨422, "DU/2017/59"⟩, ⟨426, "DU/2017/2203"⟩, ⟨432, "DU/2019/1818"⟩, ⟨432, "DU/2003/1143"⟩, ⟨436, "DU/2019/1818"⟩, ⟨461, "DU/2004/593"⟩, ⟨463, "DU/2004/593"⟩, ⟨470, "DU/2004/593"⟩, ⟨471, "DU/2019/1818"⟩, ⟨475, "DU/1960/168"⟩, ⟨477, "DU/2004/593"⟩, ⟨477, "DU/1960/168"⟩, ⟨481, "DU/1974/141"⟩, ⟨484, "DU/2002/1679"⟩, ⟨486, "DU/2009/1240"⟩, ⟨488, "DU/2017/2203"⟩, ⟨488, "DU/2017/59"⟩, ⟨489, "DU/2017/2203"⟩, ⟨491, "DU/2017/2203"⟩, ⟨492, "DU/2001/1198"⟩, ⟨494, "DU/1996/622"⟩, ⟨495, "DU/1996/622"⟩, ⟨498, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨428, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1473

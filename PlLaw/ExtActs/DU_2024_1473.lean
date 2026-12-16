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
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨20, "DU/2018/646"⟩, ⟨37, "DU/1991/351"⟩, ⟨37, "DU/2021/2490"⟩, ⟨38, "DU/2003/873"⟩, ⟨38, "DU/2009/1240"⟩, ⟨39, "DU/2006/1658"⟩, ⟨45, "DU/1994/414"⟩, ⟨47, "DU/1966/151"⟩, ⟨48, "DU/1983/207"⟩, ⟨48, "DU/2023/1369"⟩, ⟨49, "DU/1990/179"⟩, ⟨49, "DU/2008/1570"⟩, ⟨50, "DU/1990/462"⟩, ⟨50, "DU/2008/1570"⟩, ⟨51, "DU/1991/400"⟩, ⟨51, "DU/2008/1570"⟩, ⟨52, "DU/1991/425"⟩, ⟨53, "DU/1991/444"⟩, ⟨56, "DU/1996/492"⟩, ⟨57, "DU/2001/906"⟩, ⟨71, "DU/2002/1922"⟩, ⟨72, "DU/2011/1385"⟩, ⟨73, "DU/2011/1385"⟩, ⟨74, "DU/2004/535"⟩, ⟨77, "DU/2007/590"⟩, ⟨82, "DU/2008/1459"⟩, ⟨86, "DU/2011/1385"⟩, ⟨88, "DU/2009/1540"⟩, ⟨88, "DU/2002/558"⟩, ⟨89, "DU/2017/1566"⟩, ⟨90, "DU/2018/756"⟩, ⟨90, "DU/1964/93"⟩, ⟨93, "DU/2018/2161"⟩, ⟨104, "DU/2011/1385"⟩, ⟨106, "DU/2019/1635"⟩, ⟨119, "DU/2020/374"⟩, ⟨120, "DU/2009/1540"⟩, ⟨121, "DU/2017/2361"⟩, ⟨122, "DU/2022/2463"⟩, ⟨123, "DU/2023/203"⟩, ⟨124, "DU/2023/1369"⟩, ⟨135, "DU/2017/59"⟩, ⟨139, "DU/2009/1240"⟩, ⟨142, "DU/2009/1240"⟩, ⟨143, "DU/2009/1240"⟩, ⟨144, "DU/2011/814"⟩, ⟨155, "DU/2017/59"⟩, ⟨156, "DU/1994/414"⟩, ⟨159, "DU/2017/59"⟩, ⟨160, "DU/1991/425"⟩, ⟨167, "DU/2017/59"⟩, ⟨169, "DU/2017/59"⟩, ⟨171, "DU/2019/2019"⟩, ⟨177, "DU/2019/2019"⟩, ⟨185, "DU/2018/1716"⟩, ⟨188, "DU/2018/1716"⟩, ⟨191, "DU/1997/741"⟩, ⟨193, "DU/2018/646"⟩, ⟨193, "DU/2003/873"⟩, ⟨193, "DU/2004/1291"⟩, ⟨196, "DU/2004/1291"⟩, ⟨198, "DU/1997/741"⟩, ⟨200, "DU/1997/741"⟩, ⟨202, "DU/1997/741"⟩, ⟨203, "DU/2009/1240"⟩, ⟨205, "DU/2009/1240"⟩, ⟨207, "DU/2006/1844"⟩, ⟨209, "DU/2009/1540"⟩, ⟨211, "DU/2002/558"⟩, ⟨215, "DU/2017/59"⟩, ⟨217, "DU/2017/59"⟩, ⟨218, "DU/2017/59"⟩, ⟨219, "DU/2017/59"⟩, ⟨221, "DU/2017/59"⟩, ⟨246, "DU/2016/195"⟩, ⟨252, "DU/2010/618"⟩, ⟨253, "DU/2007/1033"⟩, ⟨256, "DU/1997/553"⟩, ⟨258, "DU/1991/24"⟩, ⟨259, "DU/1991/24"⟩, ⟨260, "DU/2009/1240"⟩, ⟨270, "DU/2003/1568"⟩, ⟨271, "DU/2003/1568"⟩, ⟨273, "DU/2003/1568"⟩, ⟨275, "DU/2003/1568"⟩, ⟨276, "DU/2003/1568"⟩, ⟨277, "DU/2003/1568"⟩, ⟨278, "DU/2003/1568"⟩, ⟨280, "DU/1960/168"⟩, ⟨281, "DU/1960/168"⟩, ⟨284, "DU/1991/350"⟩, ⟨288, "DU/2003/1568"⟩, ⟨292, "DU/2018/2161"⟩, ⟨294, "DU/2018/2161"⟩, ⟨295, "DU/2018/2161"⟩, ⟨296, "DU/2018/2161"⟩, ⟨298, "DU/1997/602"⟩, ⟨302, "DU/1997/602"⟩, ⟨303, "DU/1997/602"⟩, ⟨305, "DU/1997/776"⟩, ⟨307, "DU/1997/776"⟩, ⟨309, "DU/1997/602"⟩, ⟨310, "DU/2024/1165"⟩, ⟨314, "DU/2009/1240"⟩, ⟨317, "DU/2009/1240"⟩, ⟨318, "DU/2009/1240"⟩, ⟨321, "DU/2001/1371"⟩, ⟨324, "DU/2001/1371"⟩, ⟨331, "DU/2003/1143"⟩, ⟨332, "DU/2003/1143"⟩, ⟨333, "DU/2003/1143"⟩, ⟨334, "DU/2003/1143"⟩, ⟨337, "DU/2002/1204"⟩, ⟨342, "DU/2003/1143"⟩, ⟨350, "DU/2003/1143"⟩, ⟨353, "DU/2006/651"⟩, ⟨354, "DU/2022/1812"⟩, ⟨356, "DU/2022/1812"⟩, ⟨356, "DU/2009/1240"⟩, ⟨382, "DU/2008/1227"⟩, ⟨386, "DU/2008/1227"⟩, ⟨387, "DU/2008/1227"⟩, ⟨388, "DU/2017/1566"⟩, ⟨389, "DU/2004/880"⟩, ⟨390, "DU/2004/880"⟩, ⟨391, "DU/2004/880"⟩, ⟨392, "DU/2004/880"⟩, ⟨393, "DU/2004/880"⟩, ⟨400, "DU/2017/1566"⟩, ⟨402, "DU/2008/1227"⟩, ⟨403, "DU/1960/168"⟩, ⟨406, "DU/2009/1240"⟩, ⟨407, "DU/2009/1240"⟩, ⟨409, "DU/2018/1668"⟩, ⟨411, "DU/2000/580"⟩, ⟨411, "DU/2016/862"⟩, ⟨411, "DU/2017/59"⟩, ⟨412, "DU/2017/59"⟩, ⟨415, "DU/2017/59"⟩, ⟨418, "DU/2017/2203"⟩, ⟨424, "DU/2019/1818"⟩, ⟨424, "DU/2003/1143"⟩, ⟨427, "DU/2019/1818"⟩, ⟨451, "DU/2004/593"⟩, ⟨453, "DU/2004/593"⟩, ⟨458, "DU/2004/593"⟩, ⟨459, "DU/2019/1818"⟩, ⟨463, "DU/1960/168"⟩, ⟨465, "DU/2004/593"⟩, ⟨465, "DU/1960/168"⟩, ⟨469, "DU/1974/141"⟩, ⟨472, "DU/2002/1679"⟩, ⟨474, "DU/2009/1240"⟩, ⟨476, "DU/2017/2203"⟩, ⟨476, "DU/2017/59"⟩, ⟨477, "DU/2017/2203"⟩, ⟨479, "DU/2017/2203"⟩, ⟨480, "DU/2001/1198"⟩, ⟨482, "DU/1996/622"⟩, ⟨483, "DU/1996/622"⟩, ⟨486, "DU/2004/593"⟩, ⟨561, "DU/1966/151"⟩, ⟨561, "DU/1991/400"⟩, ⟨561, "DU/2001/906"⟩, ⟨561, "DU/2004/535"⟩, ⟨561, "DU/2009/1540"⟩, ⟨561, "DU/2018/2161"⟩, ⟨561, "DU/2020/374"⟩, ⟨561, "DU/2022/2463"⟩, ⟨561, "DU/2023/1369"⟩, ⟨561, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨420, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1473

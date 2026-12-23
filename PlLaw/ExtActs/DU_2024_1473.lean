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
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨37, "DU/1991/351"⟩, ⟨37, "DU/2021/2490"⟩, ⟨47, "DU/1966/151"⟩, ⟨48, "DU/1983/207"⟩, ⟨49, "DU/1990/179"⟩, ⟨50, "DU/1990/462"⟩, ⟨51, "DU/1991/400"⟩, ⟨52, "DU/1991/425"⟩, ⟨53, "DU/1991/444"⟩, ⟨56, "DU/1996/492"⟩, ⟨57, "DU/2001/906"⟩, ⟨64, "DU/2001/627"⟩, ⟨65, "DU/2001/627"⟩, ⟨74, "DU/2002/1922"⟩, ⟨77, "DU/2004/535"⟩, ⟨80, "DU/2007/590"⟩, ⟨89, "DU/2008/1459"⟩, ⟨95, "DU/2009/1540"⟩, ⟨96, "DU/2017/1566"⟩, ⟨97, "DU/2018/756"⟩, ⟨97, "DU/1964/93"⟩, ⟨100, "DU/2018/2161"⟩, ⟨113, "DU/2019/1635"⟩, ⟨126, "DU/2020/374"⟩, ⟨129, "DU/2022/2463"⟩, ⟨130, "DU/2023/203"⟩, ⟨131, "DU/2023/1369"⟩, ⟨146, "DU/2009/1240"⟩, ⟨150, "DU/2009/1240"⟩, ⟨151, "DU/2009/1240"⟩, ⟨152, "DU/2011/814"⟩, ⟨164, "DU/2017/59"⟩, ⟨165, "DU/1994/414"⟩, ⟨168, "DU/2017/59"⟩, ⟨169, "DU/1991/425"⟩, ⟨176, "DU/2017/59"⟩, ⟨178, "DU/2017/59"⟩, ⟨180, "DU/2019/2019"⟩, ⟨186, "DU/2019/2019"⟩, ⟨195, "DU/2018/1716"⟩, ⟨198, "DU/2018/1716"⟩, ⟨202, "DU/1997/741"⟩, ⟨203, "DU/1997/741"⟩, ⟨205, "DU/2018/646"⟩, ⟨205, "DU/2003/873"⟩, ⟨205, "DU/2004/1291"⟩, ⟨208, "DU/2004/1291"⟩, ⟨210, "DU/1997/741"⟩, ⟨212, "DU/1997/741"⟩, ⟨214, "DU/1997/741"⟩, ⟨215, "DU/2009/1240"⟩, ⟨217, "DU/2009/1240"⟩, ⟨219, "DU/2006/1844"⟩, ⟨221, "DU/2009/1540"⟩, ⟨224, "DU/2002/558"⟩, ⟨225, "DU/2002/558"⟩, ⟨228, "DU/2017/59"⟩, ⟨230, "DU/2017/59"⟩, ⟨231, "DU/2017/59"⟩, ⟨232, "DU/2017/59"⟩, ⟨233, "DU/2017/59"⟩, ⟨258, "DU/2016/195"⟩, ⟨264, "DU/2010/618"⟩, ⟨265, "DU/2007/1033"⟩, ⟨268, "DU/1997/553"⟩, ⟨270, "DU/1991/24"⟩, ⟨271, "DU/1991/24"⟩, ⟨272, "DU/2009/1240"⟩, ⟨282, "DU/2003/1568"⟩, ⟨283, "DU/2003/1568"⟩, ⟨285, "DU/2003/1568"⟩, ⟨287, "DU/2003/1568"⟩, ⟨288, "DU/2003/1568"⟩, ⟨289, "DU/2003/1568"⟩, ⟨290, "DU/2003/1568"⟩, ⟨292, "DU/1960/168"⟩, ⟨293, "DU/1960/168"⟩, ⟨296, "DU/1991/350"⟩, ⟨299, "DU/2003/1568"⟩, ⟨303, "DU/2018/2161"⟩, ⟨305, "DU/2018/2161"⟩, ⟨306, "DU/2018/2161"⟩, ⟨307, "DU/2018/2161"⟩, ⟨309, "DU/1997/602"⟩, ⟨313, "DU/1997/602"⟩, ⟨314, "DU/1997/602"⟩, ⟨316, "DU/1997/776"⟩, ⟨318, "DU/1997/776"⟩, ⟨321, "DU/1997/602"⟩, ⟨322, "DU/2024/1165"⟩, ⟨326, "DU/2009/1240"⟩, ⟨330, "DU/2009/1240"⟩, ⟨331, "DU/2009/1240"⟩, ⟨335, "DU/2001/1371"⟩, ⟨338, "DU/2001/1371"⟩, ⟨344, "DU/2003/1143"⟩, ⟨345, "DU/2003/1143"⟩, ⟨346, "DU/2003/1143"⟩, ⟨347, "DU/2003/1143"⟩, ⟨350, "DU/2002/1204"⟩, ⟨356, "DU/2003/1143"⟩, ⟨364, "DU/2003/1143"⟩, ⟨367, "DU/2006/651"⟩, ⟨368, "DU/2022/1812"⟩, ⟨370, "DU/2022/1812"⟩, ⟨370, "DU/2009/1240"⟩, ⟨396, "DU/2008/1227"⟩, ⟨400, "DU/2008/1227"⟩, ⟨401, "DU/2008/1227"⟩, ⟨402, "DU/2017/1566"⟩, ⟨403, "DU/2004/880"⟩, ⟨404, "DU/2004/880"⟩, ⟨405, "DU/2004/880"⟩, ⟨406, "DU/2004/880"⟩, ⟨407, "DU/2004/880"⟩, ⟨414, "DU/2017/1566"⟩, ⟨416, "DU/2008/1227"⟩, ⟨417, "DU/1960/168"⟩, ⟨420, "DU/2009/1240"⟩, ⟨421, "DU/2009/1240"⟩, ⟨423, "DU/2018/1668"⟩, ⟨425, "DU/2000/580"⟩, ⟨425, "DU/2016/862"⟩, ⟨425, "DU/2017/59"⟩, ⟨426, "DU/2016/862"⟩, ⟨426, "DU/2017/59"⟩, ⟨429, "DU/2017/59"⟩, ⟨433, "DU/2017/2203"⟩, ⟨439, "DU/2019/1818"⟩, ⟨439, "DU/2003/1143"⟩, ⟨443, "DU/2019/1818"⟩, ⟨468, "DU/2004/593"⟩, ⟨470, "DU/2004/593"⟩, ⟨477, "DU/2004/593"⟩, ⟨478, "DU/2019/1818"⟩, ⟨482, "DU/1960/168"⟩, ⟨484, "DU/2004/593"⟩, ⟨484, "DU/1960/168"⟩, ⟨488, "DU/1974/141"⟩, ⟨491, "DU/2002/1679"⟩, ⟨493, "DU/2009/1240"⟩, ⟨495, "DU/2017/2203"⟩, ⟨495, "DU/2017/59"⟩, ⟨496, "DU/2017/2203"⟩, ⟨498, "DU/2017/2203"⟩, ⟨499, "DU/2001/1198"⟩, ⟨501, "DU/1996/622"⟩, ⟨502, "DU/1996/622"⟩, ⟨505, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨435, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1473

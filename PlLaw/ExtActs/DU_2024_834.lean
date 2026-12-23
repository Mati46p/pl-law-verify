import PlLaw.Ext

/-! DU/2024/834: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_834
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1752" => .uchylony
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1735" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/1362" => .uchylony
  | "DU/2020/2173" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1425" => .uchylony
  | "DU/2021/1747" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1188" => .uchylony
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2279" => .uchylony
  | "DU/2022/2512" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/406" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/673" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1072" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1173" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1622" => .uchylony
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1650" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | "DU/2023/294" => .uchylony
  | "DU/2023/343" => .uchylony
  | "DU/2023/415" => .uchylony
  | "DU/2023/489" => .uchylony
  | "DU/2023/571" => .uchylony
  | "DU/2023/633" => .uchylony
  | "DU/2023/667" => .uchylony
  | "DU/2023/846" => .uchylony
  | "DU/2023/875" => .uchylony
  | "DU/2023/913" => .uchylony
  | "DU/2023/960" => .uchylony
  | "DU/2023/970" => .uchylony
  | "DU/2024/123" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/133" => .uchylony
  | "DU/2024/167" => .uchylony
  | "DU/2024/190" => .uchylony
  | "DU/2024/20" => .uchylony
  | "DU/2024/227" => .obowiazujacy
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/248" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/303" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/405" => .uchylony
  | "DU/2024/409" => .uchylony
  | "DU/2024/412" => .uchylony
  | "DU/2024/415" => .uchylony
  | "DU/2024/424" => .uchylony
  | "DU/2024/441" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/545" => .uchylony
  | "DU/2024/551" => .uchylony
  | "DU/2024/555" => .uchylony
  | "DU/2024/604" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/85" => .uchylony
  | "DU/2024/97" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2023/2029"⟩, ⟨0, "DU/2024/731"⟩, ⟨0, "DU/1991/131"⟩, ⟨3, "DU/1994/414"⟩, ⟨11, "DU/1995/243"⟩, ⟨12, "DU/2023/1195"⟩, ⟨12, "DU/2023/1234"⟩, ⟨12, "DU/2023/1641"⟩, ⟨12, "DU/1996/492"⟩, ⟨19, "DU/2024/123"⟩, ⟨19, "DU/1996/561"⟩, ⟨20, "DU/1997/348"⟩, ⟨37, "DU/2023/2029"⟩, ⟨37, "DU/1997/943"⟩, ⟨54, "DU/1997/602"⟩, ⟨55, "DU/2023/1429"⟩, ⟨55, "DU/2023/1672"⟩, ⟨55, "DU/1998/1118"⟩, ⟨56, "DU/2000/856"⟩, ⟨57, "DU/2023/1890"⟩, ⟨57, "DU/2001/18"⟩, ⟨60, "DU/2000/1321"⟩, ⟨63, "DU/2001/627"⟩, ⟨64, "DU/2023/2029"⟩, ⟨64, "DU/2003/449"⟩, ⟨67, "DU/2003/594"⟩, ⟨72, "DU/2003/873"⟩, ⟨77, "DU/2024/731"⟩, ⟨80, "DU/2005/1493"⟩, ⟨92, "DU/2006/1199"⟩, ⟨95, "DU/2023/1681"⟩, ⟨95, "DU/2006/1200"⟩, ⟨98, "DU/2006/1592"⟩, ⟨102, "DU/2023/1681"⟩, ⟨102, "DU/2007/343"⟩, ⟨103, "DU/2007/589"⟩, ⟨104, "DU/2007/590"⟩, ⟨105, "DU/2007/1031"⟩, ⟨106, "DU/2007/1379"⟩, ⟨107, "DU/2008/1227"⟩, ⟨108, "DU/2009/700"⟩, ⟨111, "DU/2009/1070"⟩, ⟨116, "DU/2010/404"⟩, ⟨124, "DU/2024/227"⟩, ⟨124, "DU/2010/616"⟩, ⟨125, "DU/2010/675"⟩, ⟨126, "DU/2010/1700"⟩, ⟨132, "DU/2023/1688"⟩, ⟨132, "DU/2023/2029"⟩, ⟨132, "DU/2011/981"⟩, ⟨133, "DU/2011/789"⟩, ⟨138, "DU/2011/1386"⟩, ⟨139, "DU/2013/1160"⟩, ⟨140, "DU/2023/1597"⟩, ⟨140, "DU/2023/1681"⟩, ⟨140, "DU/2023/1762"⟩, ⟨140, "DU/2015/478"⟩, ⟨145, "DU/2015/1265"⟩, ⟨148, "DU/2015/1272"⟩, ⟨150, "DU/2016/2259"⟩, ⟨159, "DU/2023/1394"⟩, ⟨159, "DU/2023/1506"⟩, ⟨159, "DU/2023/1681"⟩, ⟨159, "DU/2018/317"⟩, ⟨165, "DU/2018/1089"⟩, ⟨168, "DU/2023/1703"⟩, ⟨168, "DU/2018/1560"⟩, ⟨172, "DU/2018/1735"⟩, ⟨189, "DU/2019/630"⟩, ⟨196, "DU/2019/1924"⟩, ⟨197, "DU/2020/568"⟩, ⟨205, "DU/2021/255"⟩, ⟨215, "DU/2021/464"⟩, ⟨216, "DU/2021/2333"⟩, ⟨217, "DU/2022/655"⟩, ⟨218, "DU/2024/232"⟩, ⟨218, "DU/2022/583"⟩, ⟨228, "DU/2022/2243"⟩, ⟨229, "DU/2022/2687"⟩, ⟨230, "DU/2023/203"⟩, ⟨235, "DU/2023/1831"⟩, ⟨236, "DU/2024/123"⟩, ⟨250, "DU/1974/141"⟩, ⟨251, "DU/2008/1505"⟩, ⟨274, "DU/1974/141"⟩, ⟨275, "DU/2008/1505"⟩, ⟨281, "DU/2009/1240"⟩, ⟨297, "DU/2009/1240"⟩, ⟨300, "DU/2009/1240"⟩, ⟨301, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/960"⟩, ⟨3, "DU/2024/725"⟩, ⟨11, "DU/2023/1072"⟩, ⟨12, "DU/2022/1188"⟩, ⟨19, "DU/2023/343"⟩, ⟨20, "DU/2024/266"⟩, ⟨37, "DU/2022/2512"⟩, ⟨54, "DU/2023/1047"⟩, ⟨55, "DU/2023/1251"⟩, ⟨56, "DU/2016/1752"⟩, ⟨57, "DU/2023/1173"⟩, ⟨60, "DU/2023/1622"⟩, ⟨63, "DU/2024/54"⟩, ⟨64, "DU/2020/1362"⟩, ⟨67, "DU/2024/441"⟩, ⟨72, "DU/2023/571"⟩, ⟨77, "DU/2024/34"⟩, ⟨77, "DU/2004/1800"⟩, ⟨80, "DU/2024/424"⟩, ⟨92, "DU/2024/20"⟩, ⟨95, "DU/2023/846"⟩, ⟨98, "DU/2024/273"⟩, ⟨102, "DU/2023/1650"⟩, ⟨103, "DU/2024/97"⟩, ⟨104, "DU/2023/122"⟩, ⟨105, "DU/2022/406"⟩, ⟨106, "DU/2024/415"⟩, ⟨107, "DU/2023/1094"⟩, ⟨108, "DU/2024/551"⟩, ⟨111, "DU/2022/673"⟩, ⟨116, "DU/2020/2173"⟩, ⟨124, "DU/2022/2279"⟩, ⟨125, "DU/2024/604"⟩, ⟨126, "DU/2023/970"⟩, ⟨132, "DU/2023/633"⟩, ⟨133, "DU/2024/412"⟩, ⟨138, "DU/2021/1425"⟩, ⟨139, "DU/2021/1747"⟩, ⟨140, "DU/2023/1436"⟩, ⟨145, "DU/2024/555"⟩, ⟨148, "DU/2023/415"⟩, ⟨149, "DU/2015/1705"⟩, ⟨150, "DU/2024/125"⟩, ⟨159, "DU/2023/875"⟩, ⟨165, "DU/2024/545"⟩, ⟨168, "DU/2023/913"⟩, ⟨181, "DU/2023/489"⟩, ⟨181, "DU/2019/229"⟩, ⟨189, "DU/2024/405"⟩, ⟨196, "DU/2024/133"⟩, ⟨205, "DU/2023/294"⟩, ⟨215, "DU/2024/85"⟩, ⟨216, "DU/2023/667"⟩, ⟨217, "DU/2024/248"⟩, ⟨218, "DU/2024/167"⟩, ⟨228, "DU/2024/190"⟩, ⟨229, "DU/2024/303"⟩, ⟨250, "DU/2023/1465"⟩, ⟨251, "DU/2024/409"⟩, ⟨281, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_834

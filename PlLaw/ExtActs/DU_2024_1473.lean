import PlLaw.Ext

/-! DU/2024/1473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/483" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1471" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/946" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1897" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2241" => .uchylony
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1983" => .uchylony
  | "DU/2023/203" => .obowiazujacy
  | "DU/2023/227" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/802" => .uchylony
  | "DU/2024/1006" => .uchylony
  | "DU/2024/105" => .obowiazujacy
  | "DU/2024/1050" => .uchylony
  | "DU/2024/1087" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/113" => .uchylony
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1190" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1251" => .obowiazujacy
  | "DU/2024/1320" => .uchylony
  | "DU/2024/1368" => .uchylony
  | "DU/2024/1386" => .uchylony
  | "DU/2024/1409" => .uchylony
  | "DU/2024/1443" => .uchylony
  | "DU/2024/1446" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/152" => .uchylony
  | "DU/2024/324" => .uchylony
  | "DU/2024/340" => .uchylony
  | "DU/2024/356" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/421" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/530" => .uchylony
  | "DU/2024/534" => .uchylony
  | "DU/2024/596" => .uchylony
  | "DU/2024/654" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/728" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/737" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/750" => .uchylony
  | "DU/2024/754" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/862" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨37, "DU/1991/351"⟩, ⟨37, "DU/2021/2490"⟩, ⟨47, "DU/2023/2760"⟩, ⟨47, "DU/2024/858"⟩, ⟨47, "DU/2024/859"⟩, ⟨47, "DU/2024/1222"⟩, ⟨47, "DU/1966/151"⟩, ⟨48, "DU/1983/207"⟩, ⟨49, "DU/2024/1089"⟩, ⟨49, "DU/2024/1222"⟩, ⟨49, "DU/2024/1248"⟩, ⟨49, "DU/1990/179"⟩, ⟨50, "DU/2024/1089"⟩, ⟨50, "DU/2024/1222"⟩, ⟨50, "DU/2024/1248"⟩, ⟨50, "DU/1990/462"⟩, ⟨51, "DU/1991/400"⟩, ⟨52, "DU/2024/854"⟩, ⟨52, "DU/1991/425"⟩, ⟨53, "DU/1991/444"⟩, ⟨56, "DU/1996/492"⟩, ⟨57, "DU/2001/906"⟩, ⟨71, "DU/2002/1922"⟩, ⟨74, "DU/2024/852"⟩, ⟨74, "DU/2004/535"⟩, ⟨77, "DU/2024/834"⟩, ⟨77, "DU/2024/1222"⟩, ⟨77, "DU/2007/590"⟩, ⟨82, "DU/2008/1459"⟩, ⟨88, "DU/2009/1540"⟩, ⟨89, "DU/2024/1089"⟩, ⟨89, "DU/2017/1566"⟩, ⟨90, "DU/2018/756"⟩, ⟨90, "DU/2019/1309"⟩, ⟨90, "DU/2021/11"⟩, ⟨90, "DU/2022/1561"⟩, ⟨90, "DU/2023/1114"⟩, ⟨90, "DU/1964/93"⟩, ⟨93, "DU/2018/2161"⟩, ⟨106, "DU/2019/1635"⟩, ⟨106, "DU/2020/1610"⟩, ⟨106, "DU/2023/347"⟩, ⟨119, "DU/2024/1089"⟩, ⟨119, "DU/2024/1222"⟩, ⟨119, "DU/2020/374"⟩, ⟨122, "DU/2022/2463"⟩, ⟨123, "DU/2023/203"⟩, ⟨124, "DU/2023/1369"⟩, ⟨137, "DU/2009/1240"⟩, ⟨141, "DU/2009/1240"⟩, ⟨142, "DU/2009/1240"⟩, ⟨143, "DU/2024/858"⟩, ⟨143, "DU/2011/814"⟩, ⟨155, "DU/2024/854"⟩, ⟨155, "DU/2017/59"⟩, ⟨156, "DU/2024/834"⟩, ⟨156, "DU/2024/1222"⟩, ⟨156, "DU/1994/414"⟩, ⟨158, "DU/2017/59"⟩, ⟨160, "DU/2017/59"⟩, ⟨162, "DU/2019/2019"⟩, ⟨168, "DU/2019/2019"⟩, ⟨174, "DU/2006/1844"⟩, ⟨176, "DU/2009/1540"⟩, ⟨179, "DU/2002/558"⟩, ⟨180, "DU/2002/558"⟩, ⟨183, "DU/2017/59"⟩, ⟨185, "DU/2017/59"⟩, ⟨186, "DU/2017/59"⟩, ⟨187, "DU/2017/59"⟩, ⟨188, "DU/2017/59"⟩, ⟨213, "DU/2024/858"⟩, ⟨213, "DU/2016/195"⟩, ⟨219, "DU/2010/618"⟩, ⟨220, "DU/2024/105"⟩, ⟨220, "DU/2007/1033"⟩, ⟨223, "DU/1997/553"⟩, ⟨225, "DU/2009/1240"⟩, ⟨233, "DU/2024/1251"⟩, ⟨233, "DU/1997/602"⟩, ⟨237, "DU/1997/602"⟩, ⟨238, "DU/1997/602"⟩, ⟨240, "DU/2024/858"⟩, ⟨240, "DU/2024/1089"⟩, ⟨240, "DU/2024/1165"⟩, ⟨240, "DU/1997/776"⟩, ⟨241, "DU/1997/776"⟩, ⟨244, "DU/1997/776"⟩, ⟨245, "DU/2024/731"⟩, ⟨245, "DU/2001/1371"⟩, ⟨248, "DU/2001/1371"⟩, ⟨254, "DU/2003/1143"⟩, ⟨255, "DU/2003/1143"⟩, ⟨256, "DU/2003/1143"⟩, ⟨257, "DU/2003/1143"⟩, ⟨260, "DU/2024/1222"⟩, ⟨260, "DU/2002/1204"⟩, ⟨262, "DU/2024/742"⟩, ⟨262, "DU/2024/858"⟩, ⟨262, "DU/2024/863"⟩, ⟨262, "DU/2024/1089"⟩, ⟨263, "DU/2006/651"⟩, ⟨264, "DU/2022/1812"⟩, ⟨266, "DU/2024/862"⟩, ⟨266, "DU/2022/1812"⟩, ⟨266, "DU/2009/1240"⟩, ⟨273, "DU/2008/1227"⟩, ⟨277, "DU/2017/59"⟩, ⟨281, "DU/2017/2203"⟩, ⟨287, "DU/2019/1818"⟩, ⟨287, "DU/2003/1143"⟩, ⟨291, "DU/2019/1818"⟩, ⟨294, "DU/1997/483"⟩, ⟨294, "DU/2001/319"⟩, ⟨294, "DU/2006/1471"⟩, ⟨294, "DU/2009/946"⟩, ⟨294, "DU/2002/558"⟩, ⟨311, "DU/2024/878"⟩, ⟨311, "DU/2024/1222"⟩, ⟨311, "DU/1974/141"⟩, ⟨314, "DU/2023/1667"⟩, ⟨314, "DU/2002/1679"⟩, ⟨316, "DU/2022/902"⟩, ⟨316, "DU/2001/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/654"⟩, ⟨47, "DU/2023/2505"⟩, ⟨48, "DU/2024/596"⟩, ⟨49, "DU/2024/145"⟩, ⟨49, "DU/2024/1006"⟩, ⟨50, "DU/2024/915"⟩, ⟨51, "DU/2024/1443"⟩, ⟨52, "DU/2024/750"⟩, ⟨53, "DU/2024/530"⟩, ⟨56, "DU/2024/1050"⟩, ⟨57, "DU/2024/1190"⟩, ⟨71, "DU/2024/1368"⟩, ⟨74, "DU/2024/361"⟩, ⟨77, "DU/2023/122"⟩, ⟨82, "DU/2024/1446"⟩, ⟨88, "DU/2023/227"⟩, ⟨89, "DU/2024/1087"⟩, ⟨93, "DU/2023/1983"⟩, ⟨106, "DU/2024/1006"⟩, ⟨119, "DU/2024/340"⟩, ⟨122, "DU/2024/1409"⟩, ⟨123, "DU/2024/1386"⟩, ⟨137, "DU/2023/1270"⟩, ⟨143, "DU/2024/152"⟩, ⟨155, "DU/2024/737"⟩, ⟨156, "DU/2024/725"⟩, ⟨162, "DU/2024/1320"⟩, ⟨176, "DU/2023/227"⟩, ⟨179, "DU/2017/1897"⟩, ⟨213, "DU/2024/421"⟩, ⟨219, "DU/2024/534"⟩, ⟨225, "DU/2023/1270"⟩, ⟨240, "DU/2024/44"⟩, ⟨245, "DU/2024/728"⟩, ⟨254, "DU/2022/2241"⟩, ⟨260, "DU/2020/344"⟩, ⟨262, "DU/2024/475"⟩, ⟨262, "DU/2004/1001"⟩, ⟨263, "DU/2023/802"⟩, ⟨264, "DU/2024/113"⟩, ⟨266, "DU/2024/324"⟩, ⟨273, "DU/2024/1112"⟩, ⟨281, "DU/2024/754"⟩, ⟨283, "DU/2024/356"⟩, ⟨283, "DU/2003/1966"⟩, ⟨294, "DU/2017/1897"⟩, ⟨311, "DU/2023/1465"⟩, ⟨314, "DU/2020/2207"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1473

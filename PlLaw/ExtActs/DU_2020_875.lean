import PlLaw.Ext

/-! DU/2020/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1846" => .uchylony
  | "DU/2017/2092" => .uchylony
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2018/1205" => .uchylony
  | "DU/2018/128" => .uchylony
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1924" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/118" => .uchylony
  | "DU/2019/1239" => .uchylony
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1507" => .uchylony
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1690" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1801" => .uchylony
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/1843" => .uchylony
  | "DU/2019/1895" => .uchylony
  | "DU/2019/1950" => .uchylony
  | "DU/2019/2010" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2128" => .obowiazujacy
  | "DU/2019/213" => .uchylony
  | "DU/2019/2140" => .uchylony
  | "DU/2019/2181" => .uchylony
  | "DU/2019/2199" => .uchylony
  | "DU/2019/2227" => .obowiazujacy
  | "DU/2019/2248" => .obowiazujacy
  | "DU/2019/2410" => .uchylony
  | "DU/2019/2460" => .uchylony
  | "DU/2019/2473" => .obowiazujacy
  | "DU/2019/2475" => .uchylony
  | "DU/2019/294" => .uchylony
  | "DU/2019/39" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/542" => .uchylony
  | "DU/2019/568" => .uchylony
  | "DU/2019/669" => .uchylony
  | "DU/2019/710" => .uchylony
  | "DU/2019/740" => .uchylony
  | "DU/2020/111" => .uchylony
  | "DU/2020/148" => .obowiazujacy
  | "DU/2020/150" => .obowiazujacy
  | "DU/2020/154" => .uchylony
  | "DU/2020/190" => .obowiazujacy
  | "DU/2020/226" => .uchylony
  | "DU/2020/251" => .uchylony
  | "DU/2020/252" => .obowiazujacy
  | "DU/2020/265" => .uchylony
  | "DU/2020/266" => .uchylony
  | "DU/2020/275" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/310" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/332" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/365" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/383" => .obowiazujacy
  | "DU/2020/400" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2020/426" => .uchylony
  | "DU/2020/462" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/53" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/67" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/797" => .uchylony
  | "DU/2020/808" => .uchylony
  | "DU/2020/833" => .uchylony
  | "DU/2020/843" => .obowiazujacy
  | "DU/2020/85" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1495"⟩, ⟨0, "DU/1964/93"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/2020/568"⟩, ⟨2, "DU/2020/695"⟩, ⟨2, "DU/1982/210"⟩, ⟨3, "DU/1991/350"⟩, ⟨4, "DU/2020/148"⟩, ⟨4, "DU/2020/695"⟩, ⟨4, "DU/1995/713"⟩, ⟨5, "DU/2020/284"⟩, ⟨5, "DU/1996/561"⟩, ⟨8, "DU/2019/2020"⟩, ⟨8, "DU/2020/150"⟩, ⟨8, "DU/2020/284"⟩, ⟨8, "DU/1996/622"⟩, ⟨9, "DU/2019/2128"⟩, ⟨9, "DU/2020/568"⟩, ⟨9, "DU/1997/553"⟩, ⟨10, "DU/2020/568"⟩, ⟨10, "DU/1997/776"⟩, ⟨13, "DU/2020/321"⟩, ⟨13, "DU/2020/568"⟩, ⟨13, "DU/2020/695"⟩, ⟨13, "DU/1998/887"⟩, ⟨19, "DU/2020/288"⟩, ⟨19, "DU/2001/1070"⟩, ⟨20, "DU/2001/1371"⟩, ⟨21, "DU/2003/789"⟩, ⟨24, "DU/2020/374"⟩, ⟨24, "DU/2020/695"⟩, ⟨42, "DU/2020/383"⟩, ⟨42, "DU/2005/728"⟩, ⟨43, "DU/2020/568"⟩, ⟨43, "DU/2005/1111"⟩, ⟨49, "DU/2019/2020"⟩, ⟨49, "DU/2006/651"⟩, ⟨50, "DU/2007/1378"⟩, ⟨53, "DU/2019/1495"⟩, ⟨53, "DU/2020/284"⟩, ⟨53, "DU/2020/322"⟩, ⟨53, "DU/2020/374"⟩, ⟨53, "DU/2020/567"⟩, ⟨53, "DU/2008/1570"⟩, ⟨54, "DU/2020/471"⟩, ⟨54, "DU/2010/675"⟩, ⟨55, "DU/2020/695"⟩, ⟨55, "DU/2010/1131"⟩, ⟨56, "DU/2020/374"⟩, ⟨56, "DU/2020/695"⟩, ⟨61, "DU/2019/2493"⟩, ⟨61, "DU/2020/400"⟩, ⟨61, "DU/2020/462"⟩, ⟨61, "DU/2011/13"⟩, ⟨62, "DU/2011/1367"⟩, ⟨65, "DU/2020/425"⟩, ⟨65, "DU/2012/1512"⟩, ⟨68, "DU/2013/21"⟩, ⟨72, "DU/2019/1403"⟩, ⟨72, "DU/2019/1579"⟩, ⟨72, "DU/2020/284"⟩, ⟨72, "DU/2013/888"⟩, ⟨73, "DU/2015/1358"⟩, ⟨74, "DU/2015/1255"⟩, ⟨87, "DU/2020/150"⟩, ⟨87, "DU/2020/284"⟩, ⟨87, "DU/2015/1688"⟩, ⟨88, "DU/2020/190"⟩, ⟨88, "DU/2016/177"⟩, ⟨108, "DU/2020/284"⟩, ⟨108, "DU/2020/695"⟩, ⟨108, "DU/2020/782"⟩, ⟨108, "DU/2017/1566"⟩, ⟨111, "DU/2017/2303"⟩, ⟨114, "DU/2018/700"⟩, ⟨115, "DU/2018/1669"⟩, ⟨115, "DU/2019/39"⟩, ⟨115, "DU/2019/534"⟩, ⟨115, "DU/2020/695"⟩, ⟨118, "DU/2018/1560"⟩, ⟨118, "DU/2019/2020"⟩, ⟨118, "DU/2019/2248"⟩, ⟨118, "DU/2020/695"⟩, ⟨121, "DU/2020/374"⟩, ⟨121, "DU/2020/695"⟩, ⟨121, "DU/2018/1668"⟩, ⟨131, "DU/2019/534"⟩, ⟨131, "DU/2019/2227"⟩, ⟨131, "DU/2020/284"⟩, ⟨131, "DU/2020/695"⟩, ⟨140, "DU/2019/1123"⟩, ⟨141, "DU/2019/1579"⟩, ⟨141, "DU/2020/568"⟩, ⟨141, "DU/2020/695"⟩, ⟨146, "DU/2019/1690"⟩, ⟨154, "DU/2019/1495"⟩, ⟨154, "DU/2020/568"⟩, ⟨157, "DU/2019/1798"⟩, ⟨157, "DU/2020/288"⟩, ⟨168, "DU/2019/1820"⟩, ⟨171, "DU/2020/288"⟩, ⟨174, "DU/2020/374"⟩, ⟨174, "DU/2020/567"⟩, ⟨174, "DU/2020/568"⟩, ⟨174, "DU/2020/695"⟩, ⟨178, "DU/2006/708"⟩, ⟨178, "DU/2010/523"⟩, ⟨178, "DU/2018/729"⟩, ⟨248, "DU/2020/695"⟩, ⟨254, "DU/2020/568"⟩, ⟨261, "DU/2020/285"⟩, ⟨261, "DU/2008/1505"⟩, ⟨263, "DU/2020/843"⟩, ⟨263, "DU/1997/348"⟩, ⟨265, "DU/2019/1495"⟩, ⟨265, "DU/2020/424"⟩, ⟨265, "DU/2020/374"⟩, ⟨265, "DU/2020/567"⟩, ⟨265, "DU/2020/568"⟩, ⟨265, "DU/2020/695"⟩, ⟨265, "DU/2020/875"⟩, ⟨265, "DU/2018/646"⟩, ⟨266, "DU/2019/1649"⟩, ⟨266, "DU/2019/2020"⟩, ⟨266, "DU/2013/403"⟩, ⟨267, "DU/2013/403"⟩, ⟨269, "DU/2013/1291"⟩, ⟨272, "DU/2016/64"⟩, ⟨275, "DU/2019/1043"⟩, ⟨275, "DU/2019/1495"⟩, ⟨275, "DU/1974/141"⟩, ⟨276, "DU/2019/1818"⟩, ⟨276, "DU/2003/2255"⟩, ⟨276, "DU/2014/567"⟩, ⟨279, "DU/2020/252"⟩, ⟨279, "DU/2020/568"⟩, ⟨279, "DU/1998/1118"⟩, ⟨282, "DU/2019/1622"⟩, ⟨282, "DU/2019/1690"⟩, ⟨282, "DU/2019/1818"⟩, ⟨282, "DU/2019/2473"⟩, ⟨282, "DU/2004/593"⟩, ⟨284, "DU/2002/1204"⟩, ⟨285, "DU/2004/593"⟩, ⟨286, "DU/2004/593"⟩, ⟨288, "DU/2009/800"⟩, ⟨289, "DU/2008/1656"⟩, ⟨290, "DU/1998/1118"⟩, ⟨291, "DU/2020/374"⟩, ⟨292, "DU/2020/374"⟩, ⟨306, "DU/2020/568"⟩, ⟨307, "DU/2020/568"⟩, ⟨315, "DU/1974/141"⟩, ⟨320, "DU/2020/321"⟩, ⟨320, "DU/2020/568"⟩, ⟨320, "DU/2020/695"⟩, ⟨320, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1145"⟩, ⟨1, "DU/2019/1460"⟩, ⟨2, "DU/2020/275"⟩, ⟨3, "DU/2019/1387"⟩, ⟨4, "DU/2020/67"⟩, ⟨5, "DU/2019/2181"⟩, ⟨8, "DU/2019/2010"⟩, ⟨9, "DU/2019/1950"⟩, ⟨10, "DU/2020/426"⟩, ⟨13, "DU/2020/266"⟩, ⟨19, "DU/2020/365"⟩, ⟨20, "DU/2019/2140"⟩, ⟨21, "DU/2019/710"⟩, ⟨24, "DU/2019/2460"⟩, ⟨24, "DU/2004/1800"⟩, ⟨42, "DU/2019/1801"⟩, ⟨43, "DU/2019/2199"⟩, ⟨49, "DU/2018/1205"⟩, ⟨50, "DU/2020/808"⟩, ⟨53, "DU/2019/1239"⟩, ⟨54, "DU/2019/2410"⟩, ⟨55, "DU/2020/332"⟩, ⟨56, "DU/2017/1846"⟩, ⟨56, "DU/2010/1496"⟩, ⟨61, "DU/2019/2475"⟩, ⟨62, "DU/2020/154"⟩, ⟨65, "DU/2019/568"⟩, ⟨68, "DU/2020/797"⟩, ⟨72, "DU/2019/542"⟩, ⟨73, "DU/2020/251"⟩, ⟨74, "DU/2019/294"⟩, ⟨87, "DU/2019/1895"⟩, ⟨88, "DU/2019/740"⟩, ⟨108, "DU/2020/310"⟩, ⟨111, "DU/2019/213"⟩, ⟨121, "DU/2020/85"⟩, ⟨261, "DU/2020/265"⟩, ⟨263, "DU/2020/833"⟩, ⟨265, "DU/2019/1292"⟩, ⟨266, "DU/2019/118"⟩, ⟨269, "DU/2019/669"⟩, ⟨272, "DU/2020/226"⟩, ⟨275, "DU/2019/1040"⟩, ⟨276, "DU/2020/111"⟩, ⟨276, "DU/2017/2092"⟩, ⟨279, "DU/2020/53"⟩, ⟨282, "DU/2019/1507"⟩, ⟨284, "DU/2020/344"⟩, ⟨288, "DU/2018/128"⟩, ⟨289, "DU/2018/1924"⟩, ⟨302, "DU/2019/1843"⟩, ⟨302, "DU/2004/177"⟩, ⟨320, "DU/2020/266"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_875

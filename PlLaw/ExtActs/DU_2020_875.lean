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
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1690" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/1982/210"⟩, ⟨3, "DU/1991/350"⟩, ⟨4, "DU/1995/713"⟩, ⟨5, "DU/1996/561"⟩, ⟨8, "DU/1996/622"⟩, ⟨9, "DU/1997/553"⟩, ⟨10, "DU/1997/776"⟩, ⟨13, "DU/1998/887"⟩, ⟨19, "DU/2001/1070"⟩, ⟨20, "DU/2001/1371"⟩, ⟨21, "DU/2003/789"⟩, ⟨42, "DU/2005/728"⟩, ⟨43, "DU/2005/1111"⟩, ⟨49, "DU/2006/651"⟩, ⟨50, "DU/2007/1378"⟩, ⟨53, "DU/2008/1570"⟩, ⟨54, "DU/2010/675"⟩, ⟨54, "DU/2020/568"⟩, ⟨55, "DU/2010/1131"⟩, ⟨61, "DU/2011/13"⟩, ⟨62, "DU/2011/1367"⟩, ⟨65, "DU/2012/1512"⟩, ⟨68, "DU/2013/21"⟩, ⟨72, "DU/2013/888"⟩, ⟨73, "DU/2015/1358"⟩, ⟨74, "DU/2015/1255"⟩, ⟨87, "DU/2015/1688"⟩, ⟨88, "DU/2016/177"⟩, ⟨108, "DU/2017/1566"⟩, ⟨111, "DU/2017/2303"⟩, ⟨118, "DU/2019/2019"⟩, ⟨122, "DU/2018/700"⟩, ⟨123, "DU/2018/1669"⟩, ⟨126, "DU/2018/1560"⟩, ⟨129, "DU/2018/1668"⟩, ⟨139, "DU/2019/534"⟩, ⟨146, "DU/2018/1668"⟩, ⟨148, "DU/2019/1123"⟩, ⟨149, "DU/2019/1579"⟩, ⟨154, "DU/2019/1690"⟩, ⟨162, "DU/2019/1495"⟩, ⟨165, "DU/2019/1798"⟩, ⟨176, "DU/2019/1820"⟩, ⟨179, "DU/2020/288"⟩, ⟨187, "DU/2006/708"⟩, ⟨187, "DU/2010/523"⟩, ⟨188, "DU/2018/729"⟩, ⟨196, "DU/2004/593"⟩, ⟨197, "DU/1974/141"⟩, ⟨211, "DU/2003/1568"⟩, ⟨212, "DU/2011/1368"⟩, ⟨219, "DU/1997/776"⟩, ⟨223, "DU/1964/296"⟩, ⟨228, "DU/2001/1371"⟩, ⟨235, "DU/2011/13"⟩, ⟨236, "DU/1997/348"⟩, ⟨242, "DU/1990/95"⟩, ⟨242, "DU/1998/578"⟩, ⟨242, "DU/1998/576"⟩, ⟨243, "DU/1974/141"⟩, ⟨244, "DU/2000/1321"⟩, ⟨261, "DU/2001/1070"⟩, ⟨262, "DU/2005/565"⟩, ⟨263, "DU/1991/91"⟩, ⟨266, "DU/2011/714"⟩, ⟨270, "DU/2005/1538"⟩, ⟨271, "DU/2015/478"⟩, ⟨272, "DU/2009/1070"⟩, ⟨275, "DU/2007/331"⟩, ⟨275, "DU/1964/296"⟩, ⟨277, "DU/1964/296"⟩, ⟨289, "DU/2008/1570"⟩, ⟨291, "DU/2020/695"⟩, ⟨294, "DU/2018/1668"⟩, ⟨295, "DU/2018/1668"⟩, ⟨297, "DU/2020/568"⟩, ⟨304, "DU/2008/1505"⟩, ⟨306, "DU/1997/348"⟩, ⟨308, "DU/2018/646"⟩, ⟨308, "DU/2020/374"⟩, ⟨309, "DU/2013/403"⟩, ⟨312, "DU/2013/1291"⟩, ⟨314, "DU/2016/64"⟩, ⟨317, "DU/1974/141"⟩, ⟨322, "DU/2003/2255"⟩, ⟨322, "DU/2014/567"⟩, ⟨325, "DU/1998/1118"⟩, ⟨328, "DU/2004/593"⟩, ⟨331, "DU/2004/593"⟩, ⟨332, "DU/2004/593"⟩, ⟨333, "DU/2002/1204"⟩, ⟨336, "DU/2009/800"⟩, ⟨337, "DU/2008/1656"⟩, ⟨338, "DU/1998/1118"⟩, ⟨340, "DU/1998/1118"⟩, ⟨343, "DU/2020/374"⟩, ⟨345, "DU/2020/374"⟩, ⟨346, "DU/2020/374"⟩, ⟨360, "DU/2020/568"⟩, ⟨361, "DU/2020/568"⟩, ⟨370, "DU/1974/141"⟩, ⟨375, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2004/1800"⟩, ⟨56, "DU/2010/1496"⟩, ⟨127, "DU/2004/1800"⟩, ⟨356, "DU/2004/177"⟩, ⟨380, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_875

import PlLaw.Ext

/-! DU/2017/624: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_624
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/115" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/546" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/1065" => .uchylony
  | "DU/2014/1613" => .uchylony
  | "DU/2014/700" => .uchylony
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/2100" => .uchylony
  | "DU/2015/2122" => .uchylony
  | "DU/2015/2365" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/807" => .uchylony
  | "DU/2016/1159" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1387" => .uchylony
  | "DU/2016/1474" => .uchylony
  | "DU/2016/1491" => .uchylony
  | "DU/2016/1512" => .uchylony
  | "DU/2016/1518" => .uchylony
  | "DU/2016/155" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1583" => .obowiazujacy
  | "DU/2016/1604" => .uchylony
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1827" => .uchylony
  | "DU/2016/1888" => .uchylony
  | "DU/2016/1923" => .obowiazujacy
  | "DU/2016/1926" => .obowiazujacy
  | "DU/2016/1928" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/1961" => .obowiazujacy
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2016/2042" => .uchylony
  | "DU/2016/2048" => .obowiazujacy
  | "DU/2016/2052" => .uchylony
  | "DU/2016/207" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2147" => .uchylony
  | "DU/2016/2175" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/277" => .uchylony
  | "DU/2016/356" => .uchylony
  | "DU/2016/374" => .uchylony
  | "DU/2016/401" => .uchylony
  | "DU/2016/543" => .uchylony
  | "DU/2016/572" => .uchylony
  | "DU/2016/58" => .uchylony
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/617" => .uchylony
  | "DU/2016/716" => .uchylony
  | "DU/2016/790" => .uchylony
  | "DU/2016/859" => .uchylony
  | "DU/2016/925" => .obowiazujacy
  | "DU/2016/930" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2" => .obowiazujacy
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/278" => .uchylony
  | "DU/2017/285" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/489" => .uchylony
  | "DU/2017/5" => .obowiazujacy
  | "DU/2017/562" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/623"⟩, ⟨1, "DU/2015/349"⟩, ⟨1, "DU/1982/80"⟩, ⟨4, "DU/2016/996"⟩, ⟨4, "DU/2016/1159"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2016/2175"⟩, ⟨4, "DU/2016/2261"⟩, ⟨4, "DU/1982/147"⟩, ⟨5, "DU/2016/1579"⟩, ⟨5, "DU/1984/268"⟩, ⟨6, "DU/2016/2043"⟩, ⟨6, "DU/2017/2"⟩, ⟨6, "DU/2017/38"⟩, ⟨6, "DU/1991/24"⟩, ⟨11, "DU/2016/1579"⟩, ⟨11, "DU/2016/1923"⟩, ⟨11, "DU/1991/31"⟩, ⟨12, "DU/1991/444"⟩, ⟨15, "DU/2016/2260"⟩, ⟨15, "DU/1991/464"⟩, ⟨44, "DU/2016/1926"⟩, ⟨44, "DU/2016/1933"⟩, ⟨44, "DU/2016/1948"⟩, ⟨44, "DU/2017/60"⟩, ⟨44, "DU/1992/86"⟩, ⟨52, "DU/1993/82"⟩, ⟨55, "DU/2016/1948"⟩, ⟨55, "DU/2016/2003"⟩, ⟨55, "DU/2016/2138"⟩, ⟨55, "DU/1995/433"⟩, ⟨56, "DU/2016/2260"⟩, ⟨56, "DU/1997/741"⟩, ⟨60, "DU/1997/943"⟩, ⟨63, "DU/2000/983"⟩, ⟨70, "DU/2016/1948"⟩, ⟨70, "DU/2016/1961"⟩, ⟨70, "DU/2016/2007"⟩, ⟨70, "DU/2001/44"⟩, ⟨71, "DU/2016/1579"⟩, ⟨71, "DU/2002/1682"⟩, ⟨72, "DU/2016/2260"⟩, ⟨72, "DU/2017/60"⟩, ⟨72, "DU/2003/592"⟩, ⟨81, "DU/2016/1579"⟩, ⟨81, "DU/2017/60"⟩, ⟨81, "DU/2003/2255"⟩, ⟨82, "DU/2016/1579"⟩, ⟨82, "DU/2003/2273"⟩, ⟨85, "DU/2015/1419"⟩, ⟨85, "DU/2016/1605"⟩, ⟨85, "DU/2017/5"⟩, ⟨85, "DU/2004/76"⟩, ⟨94, "DU/2003/2221"⟩, ⟨123, "DU/2016/1948"⟩, ⟨123, "DU/2004/386"⟩, ⟨152, "DU/2016/1583"⟩, ⟨152, "DU/2016/1948"⟩, ⟨152, "DU/2016/2174"⟩, ⟨152, "DU/2017/38"⟩, ⟨152, "DU/2017/60"⟩, ⟨152, "DU/2004/593"⟩, ⟨158, "DU/2004/963"⟩, ⟨158, "DU/2005/115"⟩, ⟨158, "DU/2006/546"⟩, ⟨158, "DU/2016/1228"⟩, ⟨163, "DU/2016/1579"⟩, ⟨163, "DU/2004/897"⟩, ⟨176, "DU/2016/1176"⟩, ⟨176, "DU/2017/60"⟩, ⟨176, "DU/2004/2507"⟩, ⟨179, "DU/2016/2260"⟩, ⟨179, "DU/2005/1418"⟩, ⟨180, "DU/2006/1199"⟩, ⟨181, "DU/2016/1948"⟩, ⟨181, "DU/2006/1200"⟩, ⟨182, "DU/2016/1948"⟩, ⟨182, "DU/2006/1381"⟩, ⟨198, "DU/2006/1635"⟩, ⟨199, "DU/2016/1579"⟩, ⟨199, "DU/2017/5"⟩, ⟨199, "DU/2007/427"⟩, ⟨200, "DU/2007/1378"⟩, ⟨201, "DU/2016/2048"⟩, ⟨201, "DU/2008/634"⟩, ⟨213, "DU/2016/2170"⟩, ⟨213, "DU/2009/799"⟩, ⟨220, "DU/2016/1311"⟩, ⟨220, "DU/2016/1933"⟩, ⟨220, "DU/2016/2260"⟩, ⟨220, "DU/2010/619"⟩, ⟨230, "DU/2015/349"⟩, ⟨238, "DU/2015/478"⟩, ⟨238, "DU/2015/2365"⟩, ⟨238, "DU/2016/925"⟩, ⟨238, "DU/2016/1579"⟩, ⟨238, "DU/2016/2260"⟩, ⟨244, "DU/2015/1130"⟩, ⟨244, "DU/2016/848"⟩, ⟨244, "DU/2016/1948"⟩, ⟨265, "DU/2016/195"⟩, ⟨265, "DU/2016/1579"⟩, ⟨265, "DU/2017/60"⟩, ⟨265, "DU/2017/245"⟩, ⟨266, "DU/2016/585"⟩, ⟨269, "DU/2016/2259"⟩, ⟨338, "DU/2016/2138"⟩, ⟨338, "DU/2016/2255"⟩, ⟨338, "DU/2017/60"⟩, ⟨338, "DU/1974/141"⟩, ⟨344, "DU/2003/844"⟩, ⟨358, "DU/2004/386"⟩, ⟨369, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2014/700"⟩, ⟨4, "DU/2016/790"⟩, ⟨5, "DU/2016/617"⟩, ⟨6, "DU/2016/277"⟩, ⟨11, "DU/2016/716"⟩, ⟨12, "DU/2015/2100"⟩, ⟨15, "DU/2016/1491"⟩, ⟨44, "DU/2016/1888"⟩, ⟨55, "DU/2016/207"⟩, ⟨56, "DU/2016/2147"⟩, ⟨60, "DU/2016/543"⟩, ⟨70, "DU/2016/1604"⟩, ⟨71, "DU/2016/374"⟩, ⟨72, "DU/2016/2052"⟩, ⟨81, "DU/2016/1518"⟩, ⟨82, "DU/2014/1613"⟩, ⟨85, "DU/2015/807"⟩, ⟨94, "DU/2016/58"⟩, ⟨123, "DU/2016/401"⟩, ⟨123, "DU/2017/67"⟩, ⟨152, "DU/2016/930"⟩, ⟨163, "DU/2016/155"⟩, ⟨176, "DU/2016/356"⟩, ⟨179, "DU/2016/2042"⟩, ⟨180, "DU/2017/285"⟩, ⟨181, "DU/2016/1928"⟩, ⟨182, "DU/2012/1065"⟩, ⟨198, "DU/2016/1827"⟩, ⟨199, "DU/2016/1387"⟩, ⟨200, "DU/2017/489"⟩, ⟨201, "DU/2016/1512"⟩, ⟨213, "DU/2015/2122"⟩, ⟨220, "DU/2016/572"⟩, ⟨221, "DU/2016/859"⟩, ⟨227, "DU/2017/278"⟩, ⟨227, "DU/2015/308"⟩, ⟨230, "DU/2017/562"⟩, ⟨338, "DU/2016/1666"⟩, ⟨344, "DU/2016/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_624

import PlLaw.Ext

/-! DU/2020/284: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_284
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/932" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1451" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/1367" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1277" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1593" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/1901" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨28, "DU/1959/62"⟩, ⟨31, "DU/1981/122"⟩, ⟨34, "DU/1989/163"⟩, ⟨35, "DU/1991/131"⟩, ⟨39, "DU/1991/335"⟩, ⟨43, "DU/1991/350"⟩, ⟨44, "DU/1994/398"⟩, ⟨45, "DU/1994/600"⟩, ⟨46, "DU/1995/243"⟩, ⟨49, "DU/1996/561"⟩, ⟨50, "DU/1996/622"⟩, ⟨51, "DU/1997/348"⟩, ⟨56, "DU/1997/628"⟩, ⟨57, "DU/1997/602"⟩, ⟨61, "DU/1997/741"⟩, ⟨62, "DU/1997/939"⟩, ⟨65, "DU/1999/549"⟩, ⟨66, "DU/1999/932"⟩, ⟨67, "DU/2001/18"⟩, ⟨70, "DU/2001/43"⟩, ⟨71, "DU/2001/627"⟩, ⟨86, "DU/2001/639"⟩, ⟨87, "DU/2001/747"⟩, ⟨105, "DU/2001/1196"⟩, ⟨106, "DU/2001/1451"⟩, ⟨107, "DU/2002/1112"⟩, ⟨112, "DU/2002/1178"⟩, ⟨113, "DU/2002/1287"⟩, ⟨114, "DU/2002/1800"⟩, ⟨117, "DU/2002/1956"⟩, ⟨118, "DU/2003/449"⟩, ⟨119, "DU/2003/594"⟩, ⟨127, "DU/2003/789"⟩, ⟨128, "DU/2003/592"⟩, ⟨129, "DU/2003/873"⟩, ⟨130, "DU/2004/1291"⟩, ⟨131, "DU/2005/114"⟩, ⟨134, "DU/2005/202"⟩, ⟨135, "DU/2005/1399"⟩, ⟨136, "DU/2005/1538"⟩, ⟨137, "DU/2006/1119"⟩, ⟨138, "DU/2006/1045"⟩, ⟨141, "DU/2006/1199"⟩, ⟨144, "DU/2006/1200"⟩, ⟨155, "DU/2006/1225"⟩, ⟨158, "DU/2006/1592"⟩, ⟨163, "DU/2007/493"⟩, ⟨167, "DU/2007/590"⟩, ⟨170, "DU/2007/859"⟩, ⟨171, "DU/2007/1033"⟩, ⟨174, "DU/2007/1219"⟩, ⟨177, "DU/2007/1367"⟩, ⟨180, "DU/2008/865"⟩, ⟨183, "DU/2008/1109"⟩, ⟨184, "DU/2008/1227"⟩, ⟨194, "DU/2008/1459"⟩, ⟨197, "DU/2008/1570"⟩, ⟨198, "DU/2009/666"⟩, ⟨199, "DU/2009/700"⟩, ⟨200, "DU/2009/1070"⟩, ⟨211, "DU/2009/1277"⟩, ⟨214, "DU/2009/1240"⟩, ⟨219, "DU/2009/1540"⟩, ⟨222, "DU/2010/489"⟩, ⟨225, "DU/2010/404"⟩, ⟨237, "DU/2010/616"⟩, ⟨238, "DU/2010/618"⟩, ⟨242, "DU/2010/1700"⟩, ⟨243, "DU/2011/322"⟩, ⟨244, "DU/2011/981"⟩, ⟨253, "DU/2011/1060"⟩, ⟨254, "DU/2011/1386"⟩, ⟨259, "DU/2013/21"⟩, ⟨263, "DU/2013/455"⟩, ⟨271, "DU/2013/888"⟩, ⟨272, "DU/2014/1533"⟩, ⟨273, "DU/2015/478"⟩, ⟨291, "DU/2015/881"⟩, ⟨292, "DU/2015/1223"⟩, ⟨293, "DU/2015/1322"⟩, ⟨296, "DU/2015/1272"⟩, ⟨303, "DU/2015/1265"⟩, ⟨304, "DU/2015/1688"⟩, ⟨305, "DU/2016/831"⟩, ⟨308, "DU/2016/1202"⟩, ⟨309, "DU/2016/2259"⟩, ⟨338, "DU/2017/623"⟩, ⟨339, "DU/2017/1566"⟩, ⟨343, "DU/2018/317"⟩, ⟨347, "DU/2019/534"⟩, ⟨352, "DU/2019/630"⟩, ⟨353, "DU/2019/1593"⟩, ⟨354, "DU/2019/1680"⟩, ⟨355, "DU/2019/1901"⟩, ⟨358, "DU/2019/1924"⟩, ⟨415, "DU/1974/141"⟩, ⟨428, "DU/1974/141"⟩, ⟨429, "DU/2008/1505"⟩, ⟨432, "DU/1974/141"⟩, ⟨434, "DU/2003/844"⟩, ⟨435, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨88, "DU/2001/1403"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_284

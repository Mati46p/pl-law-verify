import PlLaw.Ext

/-! DU/2022/2185: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2185
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1968/65" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2097" => .uchylony
  | "DU/2020/2167" => .uchylony
  | "DU/2020/2211" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1119" => .uchylony
  | "DU/2021/1301" => .uchylony
  | "DU/2021/1899" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2233" => .uchylony
  | "DU/2021/2354" => .uchylony
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/324" => .uchylony
  | "DU/2021/944" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1066" => .uchylony
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1173" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1523" => .uchylony
  | "DU/2022/1599" => .uchylony
  | "DU/2022/1604" => .obowiazujacy
  | "DU/2022/1688" => .uchylony
  | "DU/2022/1691" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1693" => .uchylony
  | "DU/2022/1694" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1728" => .uchylony
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1800" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2080" => .uchylony
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/218" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2183" => .uchylony
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/261" => .uchylony
  | "DU/2022/457" => .uchylony
  | "DU/2022/465" => .uchylony
  | "DU/2022/503" => .uchylony
  | "DU/2022/511" => .uchylony
  | "DU/2022/515" => .uchylony
  | "DU/2022/540" => .uchylony
  | "DU/2022/557" => .uchylony
  | "DU/2022/574" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/660" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/916" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1968/65"⟩, ⟨2, "DU/2022/1846"⟩, ⟨2, "DU/1982/147"⟩, ⟨3, "DU/2021/2469"⟩, ⟨3, "DU/2022/24"⟩, ⟨3, "DU/2022/218"⟩, ⟨3, "DU/2022/1700"⟩, ⟨3, "DU/1982/230"⟩, ⟨7, "DU/1984/97"⟩, ⟨11, "DU/2022/1768"⟩, ⟨11, "DU/2022/1783"⟩, ⟨11, "DU/1985/60"⟩, ⟨14, "DU/2022/1846"⟩, ⟨14, "DU/1989/163"⟩, ⟨18, "DU/2022/1079"⟩, ⟨18, "DU/2022/1250"⟩, ⟨18, "DU/2022/1604"⟩, ⟨18, "DU/1991/131"⟩, ⟨21, "DU/1995/713"⟩, ⟨28, "DU/1997/770"⟩, ⟨31, "DU/2022/1846"⟩, ⟨31, "DU/1997/741"⟩, ⟨36, "DU/1997/884"⟩, ⟨40, "DU/2022/1079"⟩, ⟨40, "DU/2022/1115"⟩, ⟨40, "DU/2022/1265"⟩, ⟨40, "DU/2022/1933"⟩, ⟨40, "DU/1998/887"⟩, ⟨43, "DU/2001/508"⟩, ⟨48, "DU/2000/1158"⟩, ⟨51, "DU/2001/44"⟩, ⟨52, "DU/2001/509"⟩, ⟨53, "DU/2022/1488"⟩, ⟨53, "DU/2002/676"⟩, ⟨54, "DU/2022/1715"⟩, ⟨54, "DU/2022/1846"⟩, ⟨54, "DU/2002/1112"⟩, ⟨57, "DU/2022/1846"⟩, ⟨57, "DU/2003/717"⟩, ⟨58, "DU/2022/1726"⟩, ⟨58, "DU/2004/880"⟩, ⟨63, "DU/2022/1488"⟩, ⟨63, "DU/2022/1933"⟩, ⟨63, "DU/2004/1546"⟩, ⟨82, "DU/2005/1111"⟩, ⟨85, "DU/2005/1399"⟩, ⟨88, "DU/2022/1488"⟩, ⟨88, "DU/2022/1933"⟩, ⟨88, "DU/2005/1538"⟩, ⟨100, "DU/2022/872"⟩, ⟨100, "DU/2022/1488"⟩, ⟨100, "DU/2022/1692"⟩, ⟨100, "DU/2006/1119"⟩, ⟨103, "DU/2022/583"⟩, ⟨103, "DU/2007/590"⟩, ⟨106, "DU/2022/1260"⟩, ⟨106, "DU/2022/1261"⟩, ⟨106, "DU/2022/1783"⟩, ⟨106, "DU/2022/1846"⟩, ⟨106, "DU/2008/1227"⟩, ⟨109, "DU/2012/161"⟩, ⟨112, "DU/2010/857"⟩, ⟨115, "DU/2011/529"⟩, ⟨116, "DU/2022/1261"⟩, ⟨116, "DU/2022/1504"⟩, ⟨116, "DU/2011/981"⟩, ⟨119, "DU/2022/1604"⟩, ⟨119, "DU/2011/1368"⟩, ⟨120, "DU/1960/168"⟩, ⟨123, "DU/2013/455"⟩, ⟨124, "DU/2013/1650"⟩, ⟨125, "DU/2015/222"⟩, ⟨128, "DU/2015/1569"⟩, ⟨131, "DU/2017/1566"⟩, ⟨166, "DU/2017/2361"⟩, ⟨169, "DU/2022/655"⟩, ⟨169, "DU/2022/835"⟩, ⟨169, "DU/2022/2180"⟩, ⟨169, "DU/2018/723"⟩, ⟨170, "DU/2018/1293"⟩, ⟨173, "DU/2018/1668"⟩, ⟨178, "DU/2019/1572"⟩, ⟨199, "DU/2022/1812"⟩, ⟨199, "DU/2022/1933"⟩, ⟨199, "DU/2019/2019"⟩, ⟨204, "DU/2020/374"⟩, ⟨211, "DU/2022/583"⟩, ⟨212, "DU/2022/1967"⟩, ⟨212, "DU/2022/2127"⟩, ⟨274, "DU/2022/1700"⟩, ⟨274, "DU/2022/2140"⟩, ⟨274, "DU/1974/141"⟩, ⟨275, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2000"⟩, ⟨2, "DU/2022/1728"⟩, ⟨3, "DU/2021/1119"⟩, ⟨7, "DU/2020/2167"⟩, ⟨11, "DU/2022/1693"⟩, ⟨14, "DU/2021/1990"⟩, ⟨18, "DU/2022/457"⟩, ⟨21, "DU/2022/1173"⟩, ⟨31, "DU/2021/1899"⟩, ⟨36, "DU/2020/2211"⟩, ⟨40, "DU/2022/1009"⟩, ⟨43, "DU/2021/324"⟩, ⟨48, "DU/2022/2080"⟩, ⟨51, "DU/2022/1688"⟩, ⟨52, "DU/2021/944"⟩, ⟨53, "DU/2022/557"⟩, ⟨54, "DU/2022/1235"⟩, ⟨57, "DU/2022/503"⟩, ⟨58, "DU/2022/916"⟩, ⟨63, "DU/2022/1523"⟩, ⟨82, "DU/2022/1066"⟩, ⟨85, "DU/2021/1301"⟩, ⟨88, "DU/2022/1500"⟩, ⟨100, "DU/2022/660"⟩, ⟨103, "DU/2022/261"⟩, ⟨106, "DU/2022/1029"⟩, ⟨109, "DU/2022/465"⟩, ⟨112, "DU/2022/1599"⟩, ⟨115, "DU/2022/1800"⟩, ⟨116, "DU/2022/1072"⟩, ⟨119, "DU/2022/515"⟩, ⟨123, "DU/2020/2097"⟩, ⟨124, "DU/2021/2354"⟩, ⟨125, "DU/2022/540"⟩, ⟨128, "DU/2022/1694"⟩, ⟨131, "DU/2021/2233"⟩, ⟨166, "DU/2022/511"⟩, ⟨169, "DU/2022/593"⟩, ⟨173, "DU/2022/574"⟩, ⟨178, "DU/2022/2183"⟩, ⟨199, "DU/2022/1710"⟩, ⟨204, "DU/2021/2095"⟩, ⟨274, "DU/2022/1510"⟩, ⟨275, "DU/2022/1691"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2185

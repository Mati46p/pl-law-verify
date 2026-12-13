import PlLaw.Ext

/-! DU/2019/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2245" => .uchylony
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1223" => .uchylony
  | "DU/2017/1368" => .uchylony
  | "DU/2017/1464" => .uchylony
  | "DU/2017/1508" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1577" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1832" => .uchylony
  | "DU/2017/1844" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2017/2161" => .obowiazujacy
  | "DU/2017/2195" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2344" => .uchylony
  | "DU/2017/570" => .uchylony
  | "DU/2017/599" => .obowiazujacy
  | "DU/2017/978" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1218" => .uchylony
  | "DU/2018/123" => .uchylony
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1382" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1564" => .obowiazujacy
  | "DU/2018/1592" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/167" => .uchylony
  | "DU/2018/1697" => .obowiazujacy
  | "DU/2018/1900" => .uchylony
  | "DU/2018/1945" => .uchylony
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2134" => .uchylony
  | "DU/2018/2141" => .uchylony
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2220" => .uchylony
  | "DU/2018/2221" => .uchylony
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2322" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2383" => .obowiazujacy
  | "DU/2018/2389" => .uchylony
  | "DU/2018/2429" => .obowiazujacy
  | "DU/2018/2432" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/554" => .uchylony
  | "DU/2018/603" => .uchylony
  | "DU/2018/617" => .uchylony
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | "DU/2018/986" => .uchylony
  | "DU/2018/992" => .uchylony
  | "DU/2019/42" => .obowiazujacy
  | "DU/2019/45" => .uchylony
  | "DU/2019/52" => .uchylony
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/58" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/730"⟩, ⟨0, "DU/2019/53"⟩, ⟨0, "DU/2010/1131"⟩, ⟨45, "DU/1960/168"⟩, ⟨48, "DU/1964/296"⟩, ⟨49, "DU/1997/152"⟩, ⟨50, "DU/2018/2244"⟩, ⟨50, "DU/2018/2322"⟩, ⟨50, "DU/2019/53"⟩, ⟨50, "DU/1997/602"⟩, ⟨51, "DU/2018/1544"⟩, ⟨51, "DU/2019/55"⟩, ⟨51, "DU/1997/769"⟩, ⟨52, "DU/1997/926"⟩, ⟨53, "DU/1998/887"⟩, ⟨54, "DU/1999/636"⟩, ⟨55, "DU/2018/1544"⟩, ⟨55, "DU/2000/580"⟩, ⟨56, "DU/2000/1037"⟩, ⟨59, "DU/2019/55"⟩, ⟨59, "DU/2001/1070"⟩, ⟨60, "DU/2017/1524"⟩, ⟨60, "DU/2018/650"⟩, ⟨60, "DU/2018/1544"⟩, ⟨60, "DU/2018/1669"⟩, ⟨61, "DU/2005/565"⟩, ⟨62, "DU/2005/565"⟩, ⟨63, "DU/2001/1371"⟩, ⟨64, "DU/2001/1381"⟩, ⟨66, "DU/2005/565"⟩, ⟨68, "DU/2019/55"⟩, ⟨68, "DU/2002/1007"⟩, ⟨69, "DU/2003/535"⟩, ⟨70, "DU/2003/717"⟩, ⟨71, "DU/2018/2354"⟩, ⟨71, "DU/2003/2255"⟩, ⟨74, "DU/2018/1544"⟩, ⟨74, "DU/2018/1669"⟩, ⟨74, "DU/2018/1697"⟩, ⟨74, "DU/2018/2227"⟩, ⟨74, "DU/2018/2244"⟩, ⟨74, "DU/2004/622"⟩, ⟨76, "DU/2004/2135"⟩, ⟨77, "DU/2018/1000"⟩, ⟨77, "DU/2018/1544"⟩, ⟨77, "DU/2018/1669"⟩, ⟨77, "DU/2005/565"⟩, ⟨83, "DU/2006/1410"⟩, ⟨84, "DU/2007/1378"⟩, ⟨87, "DU/2018/1544"⟩, ⟨87, "DU/2010/1427"⟩, ⟨90, "DU/2011/151"⟩, ⟨91, "DU/2018/650"⟩, ⟨91, "DU/2018/1544"⟩, ⟨91, "DU/2018/1629"⟩, ⟨91, "DU/2011/235"⟩, ⟨92, "DU/2018/2245"⟩, ⟨92, "DU/2011/814"⟩, ⟨93, "DU/2018/697"⟩, ⟨93, "DU/2018/1515"⟩, ⟨93, "DU/2018/1544"⟩, ⟨93, "DU/2018/2219"⟩, ⟨93, "DU/2018/2429"⟩, ⟨93, "DU/2011/657"⟩, ⟨94, "DU/2018/650"⟩, ⟨94, "DU/2018/697"⟩, ⟨94, "DU/2018/1515"⟩, ⟨94, "DU/2018/1544"⟩, ⟨94, "DU/2018/2429"⟩, ⟨94, "DU/2011/696"⟩, ⟨95, "DU/2011/1039"⟩, ⟨96, "DU/2018/1000"⟩, ⟨96, "DU/2018/1479"⟩, ⟨96, "DU/2018/1544"⟩, ⟨96, "DU/2018/1564"⟩, ⟨96, "DU/2018/1592"⟩, ⟨96, "DU/2013/21"⟩, ⟨97, "DU/2018/1544"⟩, ⟨97, "DU/2014/498"⟩, ⟨100, "DU/2017/2161"⟩, ⟨100, "DU/2018/1544"⟩, ⟨100, "DU/2018/1669"⟩, ⟨100, "DU/2018/2383"⟩, ⟨100, "DU/2018/2432"⟩, ⟨100, "DU/2014/1863"⟩, ⟨101, "DU/2018/2245"⟩, ⟨101, "DU/2019/42"⟩, ⟨101, "DU/2015/478"⟩, ⟨105, "DU/2018/149"⟩, ⟨105, "DU/2018/398"⟩, ⟨105, "DU/2018/1544"⟩, ⟨105, "DU/2018/1629"⟩, ⟨105, "DU/2019/55"⟩, ⟨105, "DU/2015/978"⟩, ⟨106, "DU/2015/881"⟩, ⟨107, "DU/2015/1274"⟩, ⟨108, "DU/2018/2354"⟩, ⟨108, "DU/2016/195"⟩, ⟨111, "DU/2016/2261"⟩, ⟨111, "DU/2018/723"⟩, ⟨111, "DU/2018/1544"⟩, ⟨111, "DU/2018/1669"⟩, ⟨112, "DU/2017/599"⟩, ⟨112, "DU/2018/1544"⟩, ⟨112, "DU/2018/1669"⟩, ⟨113, "DU/2017/2217"⟩, ⟨113, "DU/2018/1000"⟩, ⟨113, "DU/2018/1544"⟩, ⟨113, "DU/2018/2429"⟩, ⟨114, "DU/2018/647"⟩, ⟨114, "DU/2018/1544"⟩, ⟨114, "DU/2018/1629"⟩, ⟨114, "DU/2018/2244"⟩, ⟨115, "DU/2018/1544"⟩, ⟨123, "DU/2018/1544"⟩, ⟨124, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1464"⟩, ⟨45, "DU/2018/2096"⟩, ⟨48, "DU/2018/1360"⟩, ⟨49, "DU/2018/617"⟩, ⟨50, "DU/2018/1990"⟩, ⟨51, "DU/2018/986"⟩, ⟨52, "DU/2018/800"⟩, ⟨53, "DU/2017/1778"⟩, ⟨54, "DU/2017/1368"⟩, ⟨55, "DU/2018/1218"⟩, ⟨56, "DU/2017/1577"⟩, ⟨59, "DU/2019/52"⟩, ⟨60, "DU/2016/2245"⟩, ⟨60, "DU/2001/1083"⟩, ⟨63, "DU/2019/58"⟩, ⟨64, "DU/2017/2211"⟩, ⟨68, "DU/2019/45"⟩, ⟨69, "DU/2017/2344"⟩, ⟨70, "DU/2018/1945"⟩, ⟨71, "DU/2018/2220"⟩, ⟨74, "DU/2018/167"⟩, ⟨75, "DU/2018/1265"⟩, ⟨75, "DU/2004/1001"⟩, ⟨76, "DU/2018/1510"⟩, ⟨77, "DU/2017/570"⟩, ⟨83, "DU/2017/2195"⟩, ⟨84, "DU/2018/554"⟩, ⟨87, "DU/2018/1382"⟩, ⟨90, "DU/2017/978"⟩, ⟨91, "DU/2018/603"⟩, ⟨92, "DU/2018/1900"⟩, ⟨93, "DU/2017/1845"⟩, ⟨94, "DU/2017/1844"⟩, ⟨95, "DU/2018/123"⟩, ⟨96, "DU/2018/992"⟩, ⟨97, "DU/2017/1223"⟩, ⟨100, "DU/2017/1832"⟩, ⟨101, "DU/2018/2389"⟩, ⟨105, "DU/2017/1508"⟩, ⟨106, "DU/2018/2221"⟩, ⟨107, "DU/2018/2141"⟩, ⟨108, "DU/2018/2134"⟩, ⟨124, "DU/2017/1778"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_60

import PlLaw.Ext

/-! DU/2018/2244: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2244
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2011/151" => .obowiazujacy
  | "DU/2015/1340" => .uchylony
  | "DU/2017/1021" => .uchylony
  | "DU/2017/1150" => .uchylony
  | "DU/2017/1368" => .uchylony
  | "DU/2017/1468" => .uchylony
  | "DU/2017/1577" => .uchylony
  | "DU/2017/1768" => .uchylony
  | "DU/2017/1821" => .uchylony
  | "DU/2017/1839" => .uchylony
  | "DU/2017/1892" => .uchylony
  | "DU/2017/1983" => .uchylony
  | "DU/2017/2157" => .uchylony
  | "DU/2017/869" => .uchylony
  | "DU/2017/978" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1025" => .uchylony
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1104" => .obowiazujacy
  | "DU/2018/1114" => .uchylony
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1443" => .obowiazujacy
  | "DU/2018/1445" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1541" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1577" => .obowiazujacy
  | "DU/2018/1588" => .obowiazujacy
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/1614" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/167" => .uchylony
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1697" => .obowiazujacy
  | "DU/2018/1722" => .obowiazujacy
  | "DU/2018/1925" => .obowiazujacy
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2014" => .uchylony
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/2136" => .obowiazujacy
  | "DU/2018/2137" => .uchylony
  | "DU/2018/2159" => .obowiazujacy
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2242" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/395" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/651" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1104"⟩, ⟨0, "DU/2018/1629"⟩, ⟨0, "DU/2018/2073"⟩, ⟨0, "DU/1964/93"⟩, ⟨1, "DU/2018/1000"⟩, ⟨1, "DU/2018/1076"⟩, ⟨1, "DU/2018/1608"⟩, ⟨1, "DU/2018/1629"⟩, ⟨1, "DU/2018/2215"⟩, ⟨1, "DU/1974/141"⟩, ⟨4, "DU/1982/230"⟩, ⟨18, "DU/2018/1588"⟩, ⟨18, "DU/2018/1669"⟩, ⟨18, "DU/1984/268"⟩, ⟨22, "DU/1984/272"⟩, ⟨23, "DU/2018/1588"⟩, ⟨23, "DU/2018/1669"⟩, ⟨23, "DU/2018/1693"⟩, ⟨23, "DU/2018/1722"⟩, ⟨23, "DU/2018/2073"⟩, ⟨23, "DU/1991/31"⟩, ⟨33, "DU/1991/350"⟩, ⟨64, "DU/1992/86"⟩, ⟨95, "DU/2018/398"⟩, ⟨95, "DU/2018/650"⟩, ⟨95, "DU/2018/1629"⟩, ⟨95, "DU/2018/2212"⟩, ⟨95, "DU/1994/591"⟩, ⟨109, "DU/1994/627"⟩, ⟨110, "DU/1995/702"⟩, ⟨121, "DU/1997/602"⟩, ⟨122, "DU/1997/926"⟩, ⟨123, "DU/1998/930"⟩, ⟨150, "DU/2018/106"⟩, ⟨150, "DU/2018/138"⟩, ⟨150, "DU/2018/651"⟩, ⟨150, "DU/2018/730"⟩, ⟨150, "DU/1999/549"⟩, ⟨151, "DU/2018/1076"⟩, ⟨151, "DU/2018/1544"⟩, ⟨151, "DU/2018/1629"⟩, ⟨151, "DU/2018/1669"⟩, ⟨151, "DU/2018/1925"⟩, ⟨151, "DU/1999/636"⟩, ⟨154, "DU/2018/2159"⟩, ⟨154, "DU/2000/959"⟩, ⟨158, "DU/2018/398"⟩, ⟨158, "DU/2018/650"⟩, ⟨158, "DU/2018/1544"⟩, ⟨158, "DU/2018/2219"⟩, ⟨158, "DU/2000/1037"⟩, ⟨180, "DU/2018/1588"⟩, ⟨180, "DU/2018/1669"⟩, ⟨180, "DU/2002/1682"⟩, ⟨184, "DU/2018/2193"⟩, ⟨184, "DU/2018/2215"⟩, ⟨184, "DU/2004/535"⟩, ⟨191, "DU/2018/1544"⟩, ⟨191, "DU/2018/1669"⟩, ⟨191, "DU/2018/1697"⟩, ⟨191, "DU/2018/2227"⟩, ⟨191, "DU/2004/622"⟩, ⟨196, "DU/2004/880"⟩, ⟨197, "DU/2004/963"⟩, ⟨200, "DU/2018/2215"⟩, ⟨200, "DU/2018/2243"⟩, ⟨200, "DU/2004/1546"⟩, ⟨203, "DU/2005/1538"⟩, ⟨206, "DU/2006/379"⟩, ⟨207, "DU/2018/1669"⟩, ⟨207, "DU/2018/2136"⟩, ⟨207, "DU/2018/2227"⟩, ⟨207, "DU/2018/2242"⟩, ⟨207, "DU/2006/1225"⟩, ⟨208, "DU/2018/1039"⟩, ⟨208, "DU/2018/1356"⟩, ⟨208, "DU/2018/1629"⟩, ⟨208, "DU/2018/1697"⟩, ⟨208, "DU/2018/2227"⟩, ⟨208, "DU/2009/11"⟩, ⟨233, "DU/2011/151"⟩, ⟨238, "DU/2018/770"⟩, ⟨239, "DU/2018/647"⟩, ⟨239, "DU/2018/1544"⟩, ⟨239, "DU/2018/1629"⟩, ⟨240, "DU/2018/771"⟩, ⟨240, "DU/2018/1443"⟩, ⟨240, "DU/2018/1669"⟩, ⟨241, "DU/2018/1577"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1025"⟩, ⟨1, "DU/2018/917"⟩, ⟨4, "DU/2018/2137"⟩, ⟨18, "DU/2017/1892"⟩, ⟨22, "DU/2017/1983"⟩, ⟨23, "DU/2018/1445"⟩, ⟨33, "DU/2018/1509"⟩, ⟨64, "DU/2018/1036"⟩, ⟨95, "DU/2018/395"⟩, ⟨109, "DU/2018/2014"⟩, ⟨110, "DU/2017/869"⟩, ⟨121, "DU/2018/1990"⟩, ⟨122, "DU/2018/800"⟩, ⟨123, "DU/2017/2157"⟩, ⟨150, "DU/2017/1839"⟩, ⟨151, "DU/2017/1368"⟩, ⟨154, "DU/2017/1150"⟩, ⟨158, "DU/2017/1577"⟩, ⟨180, "DU/2017/1821"⟩, ⟨184, "DU/2018/2174"⟩, ⟨191, "DU/2018/167"⟩, ⟨196, "DU/2018/1614"⟩, ⟨197, "DU/2017/1021"⟩, ⟨200, "DU/2018/1355"⟩, ⟨203, "DU/2017/1768"⟩, ⟨206, "DU/2015/1340"⟩, ⟨207, "DU/2018/1541"⟩, ⟨208, "DU/2018/1114"⟩, ⟨233, "DU/2017/978"⟩, ⟨237, "DU/2017/1468"⟩, ⟨237, "DU/2011/1377"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2244

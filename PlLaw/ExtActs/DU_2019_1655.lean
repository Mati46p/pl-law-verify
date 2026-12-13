import PlLaw.Ext

/-! DU/2019/1655: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1655
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1411" => .obowiazujacy
  | "DU/2006/1775" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1857" => .uchylony
  | "DU/2017/2190" => .uchylony
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1355" => .uchylony
  | "DU/2018/144" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1986" => .uchylony
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2210" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2286" => .uchylony
  | "DU/2018/483" => .uchylony
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1079" => .uchylony
  | "DU/2019/1115" => .uchylony
  | "DU/2019/1127" => .uchylony
  | "DU/2019/1183" => .uchylony
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1302" => .uchylony
  | "DU/2019/1358" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1500" => .uchylony
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1528" => .uchylony
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/243" => .uchylony
  | "DU/2019/300" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/361" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/505" => .uchylony
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/540" => .uchylony
  | "DU/2019/623" => .uchylony
  | "DU/2019/643" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2019/795" => .uchylony
  | "DU/2019/852" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | "DU/2019/900" => .uchylony
  | "DU/2019/912" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1543"⟩, ⟨0, "DU/2000/1037"⟩, ⟨42, "DU/2019/1469"⟩, ⟨42, "DU/2019/1495"⟩, ⟨42, "DU/2019/1649"⟩, ⟨42, "DU/1964/296"⟩, ⟨43, "DU/2019/1495"⟩, ⟨43, "DU/2019/1501"⟩, ⟨43, "DU/2019/1553"⟩, ⟨43, "DU/2019/1579"⟩, ⟨43, "DU/1966/151"⟩, ⟨51, "DU/2019/730"⟩, ⟨51, "DU/2019/1495"⟩, ⟨51, "DU/1991/91"⟩, ⟨58, "DU/2019/1358"⟩, ⟨58, "DU/2019/1394"⟩, ⟨58, "DU/2019/1495"⟩, ⟨58, "DU/2019/1622"⟩, ⟨58, "DU/2019/1649"⟩, ⟨58, "DU/1991/350"⟩, ⟨66, "DU/1992/86"⟩, ⟨75, "DU/2019/643"⟩, ⟨75, "DU/2019/1495"⟩, ⟨75, "DU/1993/34"⟩, ⟨76, "DU/2019/1495"⟩, ⟨76, "DU/2019/1571"⟩, ⟨76, "DU/1994/591"⟩, ⟨88, "DU/1997/769"⟩, ⟨93, "DU/1997/926"⟩, ⟨97, "DU/2019/303"⟩, ⟨97, "DU/2019/730"⟩, ⟨97, "DU/2019/1495"⟩, ⟨97, "DU/2019/1553"⟩, ⟨97, "DU/2019/1590"⟩, ⟨97, "DU/1998/887"⟩, ⟨100, "DU/2002/1800"⟩, ⟨103, "DU/2019/912"⟩, ⟨103, "DU/2019/1495"⟩, ⟨103, "DU/2003/535"⟩, ⟨106, "DU/2018/2215"⟩, ⟨106, "DU/2019/53"⟩, ⟨106, "DU/2019/730"⟩, ⟨107, "DU/2004/1546"⟩, ⟨108, "DU/2019/1043"⟩, ⟨108, "DU/2019/1469"⟩, ⟨108, "DU/2019/1553"⟩, ⟨108, "DU/2005/1398"⟩, ⟨109, "DU/2005/1539"⟩, ⟨110, "DU/2005/1485"⟩, ⟨114, "DU/2018/2243"⟩, ⟨114, "DU/2018/2244"⟩, ⟨114, "DU/2019/730"⟩, ⟨114, "DU/2019/875"⟩, ⟨114, "DU/2005/1538"⟩, ⟨117, "DU/2006/1411"⟩, ⟨117, "DU/2006/1775"⟩, ⟨117, "DU/2014/1662"⟩, ⟨120, "DU/2019/1128"⟩, ⟨120, "DU/2019/1590"⟩, ⟨120, "DU/2009/417"⟩, ⟨121, "DU/2010/619"⟩, ⟨122, "DU/2018/2219"⟩, ⟨122, "DU/2019/492"⟩, ⟨122, "DU/2019/730"⟩, ⟨122, "DU/2019/959"⟩, ⟨122, "DU/2011/654"⟩, ⟨134, "DU/2018/2243"⟩, ⟨134, "DU/2019/1572"⟩, ⟨134, "DU/2015/238"⟩, ⟨138, "DU/2019/326"⟩, ⟨138, "DU/2019/912"⟩, ⟨138, "DU/2015/978"⟩, ⟨144, "DU/2019/492"⟩, ⟨144, "DU/2015/1272"⟩, ⟨148, "DU/2018/2215"⟩, ⟨148, "DU/2016/1202"⟩, ⟨149, "DU/2019/730"⟩, ⟨149, "DU/2019/1495"⟩, ⟨149, "DU/2016/996"⟩, ⟨150, "DU/2016/1920"⟩, ⟨153, "DU/2019/1309"⟩, ⟨153, "DU/2019/1571"⟩, ⟨153, "DU/2016/2259"⟩, ⟨164, "DU/2018/2243"⟩, ⟨164, "DU/2017/2486"⟩, ⟨167, "DU/2019/1520"⟩, ⟨167, "DU/2018/723"⟩, ⟨172, "DU/2019/1214"⟩, ⟨172, "DU/2019/1495"⟩, ⟨172, "DU/2018/649"⟩, ⟨173, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/505"⟩, ⟨42, "DU/2019/1460"⟩, ⟨43, "DU/2019/1438"⟩, ⟨51, "DU/2019/540"⟩, ⟨58, "DU/2019/1387"⟩, ⟨66, "DU/2019/865"⟩, ⟨75, "DU/2019/361"⟩, ⟨76, "DU/2019/351"⟩, ⟨88, "DU/2019/1500"⟩, ⟨93, "DU/2019/900"⟩, ⟨97, "DU/2019/300"⟩, ⟨100, "DU/2018/144"⟩, ⟨103, "DU/2019/498"⟩, ⟨106, "DU/2018/1986"⟩, ⟨106, "DU/2004/177"⟩, ⟨107, "DU/2018/1355"⟩, ⟨108, "DU/2019/785"⟩, ⟨109, "DU/2019/623"⟩, ⟨110, "DU/2019/852"⟩, ⟨114, "DU/2018/2286"⟩, ⟨120, "DU/2019/1127"⟩, ⟨121, "DU/2019/1183"⟩, ⟨122, "DU/2018/2190"⟩, ⟨134, "DU/2018/483"⟩, ⟨138, "DU/2019/243"⟩, ⟨144, "DU/2017/1857"⟩, ⟨148, "DU/2017/2190"⟩, ⟨149, "DU/2019/795"⟩, ⟨150, "DU/2019/1528"⟩, ⟨153, "DU/2019/1302"⟩, ⟨164, "DU/2018/2210"⟩, ⟨167, "DU/2019/1115"⟩, ⟨172, "DU/2019/1079"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1655

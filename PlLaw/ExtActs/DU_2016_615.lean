import PlLaw.Ext

/-! DU/2016/615: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_615
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2011/1054" => .uchylony
  | "DU/2012/1166" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2012/942" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2013/1382" => .uchylony
  | "DU/2013/1422" => .uchylony
  | "DU/2013/1450" => .uchylony
  | "DU/2013/246" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2014/1026" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1147" => .uchylony
  | "DU/2014/1160" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1380" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1406" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1537" => .uchylony
  | "DU/2014/157" => .uchylony
  | "DU/2014/158" => .uchylony
  | "DU/2014/1866" => .uchylony
  | "DU/2014/510" => .uchylony
  | "DU/2014/710" => .uchylony
  | "DU/2014/711" => .uchylony
  | "DU/2014/712" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2014/851" => .uchylony
  | "DU/2014/94" => .uchylony
  | "DU/2015/1011" => .uchylony
  | "DU/2015/1166" => .obowiazujacy
  | "DU/2015/121" => .uchylony
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1259" => .obowiazujacy
  | "DU/2015/1260" => .obowiazujacy
  | "DU/2015/128" => .uchylony
  | "DU/2015/1308" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1357" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1582" => .obowiazujacy
  | "DU/2015/1767" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2015/200" => .obowiazujacy
  | "DU/2015/2071" => .uchylony
  | "DU/2015/2115" => .uchylony
  | "DU/2015/233" => .uchylony
  | "DU/2015/562" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2015/641" => .uchylony
  | "DU/2015/73" => .obowiazujacy
  | "DU/2015/965" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/174" => .uchylony
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/205" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/291" => .uchylony
  | "DU/2016/299" => .uchylony
  | "DU/2016/381" => .obowiazujacy
  | "DU/2016/394" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1546"⟩, ⟨336, "DU/1920/178"⟩, ⟨337, "DU/1983/207"⟩, ⟨338, "DU/1990/462"⟩, ⟨339, "DU/1991/350"⟩, ⟨342, "DU/1992/86"⟩, ⟨347, "DU/1994/591"⟩, ⟨360, "DU/2015/901"⟩, ⟨360, "DU/1994/627"⟩, ⟨361, "DU/2015/978"⟩, ⟨361, "DU/2015/1166"⟩, ⟨361, "DU/2015/1513"⟩, ⟨361, "DU/2015/1844"⟩, ⟨361, "DU/2016/381"⟩, ⟨364, "DU/2016/195"⟩, ⟨364, "DU/1995/654"⟩, ⟨367, "DU/1997/934"⟩, ⟨368, "DU/1997/926"⟩, ⟨369, "DU/1997/939"⟩, ⟨374, "DU/2015/1513"⟩, ⟨377, "DU/2015/1348"⟩, ⟨377, "DU/2015/1830"⟩, ⟨377, "DU/2015/1844"⟩, ⟨377, "DU/2016/615"⟩, ⟨379, "DU/2014/1198"⟩, ⟨380, "DU/1998/887"⟩, ⟨383, "DU/2015/200"⟩, ⟨383, "DU/2000/948"⟩, ⟨387, "DU/2000/1037"⟩, ⟨391, "DU/2013/1036"⟩, ⟨391, "DU/2015/978"⟩, ⟨391, "DU/2001/1351"⟩, ⟨392, "DU/2015/1844"⟩, ⟨392, "DU/2016/147"⟩, ⟨392, "DU/2002/1204"⟩, ⟨393, "DU/2015/1582"⟩, ⟨393, "DU/2002/1922"⟩, ⟨394, "DU/2015/978"⟩, ⟨394, "DU/2015/1166"⟩, ⟨394, "DU/2015/1259"⟩, ⟨394, "DU/2015/1844"⟩, ⟨394, "DU/2003/535"⟩, ⟨395, "DU/2014/1146"⟩, ⟨395, "DU/2015/1513"⟩, ⟨395, "DU/2016/266"⟩, ⟨395, "DU/2003/594"⟩, ⟨398, "DU/2004/535"⟩, ⟨401, "DU/2012/1166"⟩, ⟨401, "DU/2013/1036"⟩, ⟨401, "DU/2015/1844"⟩, ⟨401, "DU/2004/871"⟩, ⟨404, "DU/2015/978"⟩, ⟨404, "DU/2015/1844"⟩, ⟨404, "DU/2004/1205"⟩, ⟨405, "DU/2015/1844"⟩, ⟨405, "DU/2004/1207"⟩, ⟨409, "DU/2015/1308"⟩, ⟨409, "DU/2015/1767"⟩, ⟨415, "DU/2015/1844"⟩, ⟨419, "DU/2015/73"⟩, ⟨419, "DU/2015/1223"⟩, ⟨419, "DU/2015/1260"⟩, ⟨419, "DU/2015/1357"⟩, ⟨419, "DU/2015/1513"⟩, ⟨419, "DU/2005/1537"⟩, ⟨438, "DU/2005/1538"⟩, ⟨463, "DU/2015/1348"⟩, ⟨463, "DU/2015/1830"⟩, ⟨463, "DU/2015/1844"⟩, ⟨463, "DU/2016/615"⟩, ⟨469, "DU/2015/978"⟩, ⟨469, "DU/2015/1260"⟩, ⟨469, "DU/2015/1844"⟩, ⟨469, "DU/2005/1539"⟩, ⟨580, "DU/2006/61"⟩, ⟨583, "DU/2006/708"⟩, ⟨584, "DU/2006/1119"⟩, ⟨590, "DU/2008/1459"⟩, ⟨591, "DU/2015/1240"⟩, ⟨591, "DU/2008/1656"⟩, ⟨592, "DU/2015/1844"⟩, ⟨592, "DU/2009/308"⟩, ⟨593, "DU/2015/1844"⟩, ⟨594, "DU/2012/855"⟩, ⟨600, "DU/2014/827"⟩, ⟨600, "DU/2015/1854"⟩, ⟨603, "DU/2015/978"⟩, ⟨603, "DU/2015/1259"⟩, ⟨603, "DU/2015/1513"⟩, ⟨603, "DU/2015/1830"⟩, ⟨603, "DU/2015/1844"⟩, ⟨604, "DU/2015/1311"⟩, ⟨604, "DU/2015/1513"⟩, ⟨604, "DU/2016/178"⟩, ⟨604, "DU/2016/394"⟩, ⟨605, "DU/2015/1348"⟩, ⟨605, "DU/2015/1830"⟩, ⟨605, "DU/2015/1844"⟩, ⟨610, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/157"⟩, ⟨336, "DU/2014/1380"⟩, ⟨337, "DU/2016/205"⟩, ⟨338, "DU/2014/1402"⟩, ⟨339, "DU/2012/361"⟩, ⟨342, "DU/2014/851"⟩, ⟨347, "DU/2013/330"⟩, ⟨360, "DU/2015/641"⟩, ⟨361, "DU/2014/1866"⟩, ⟨361, "DU/1995/18"⟩, ⟨364, "DU/2015/2071"⟩, ⟨367, "DU/2016/291"⟩, ⟨368, "DU/2015/613"⟩, ⟨369, "DU/2015/128"⟩, ⟨379, "DU/2014/1026"⟩, ⟨379, "DU/1998/685"⟩, ⟨380, "DU/2015/121"⟩, ⟨383, "DU/2014/1160"⟩, ⟨387, "DU/2013/1030"⟩, ⟨388, "DU/2016/299"⟩, ⟨388, "DU/2000/1216"⟩, ⟨391, "DU/2013/246"⟩, ⟨392, "DU/2013/1422"⟩, ⟨393, "DU/2014/711"⟩, ⟨394, "DU/2015/233"⟩, ⟨395, "DU/2014/510"⟩, ⟨398, "DU/2011/1054"⟩, ⟨401, "DU/2012/942"⟩, ⟨404, "DU/2014/1147"⟩, ⟨405, "DU/2014/710"⟩, ⟨408, "DU/2015/584"⟩, ⟨408, "DU/2004/1807"⟩, ⟨409, "DU/2015/562"⟩, ⟨409, "DU/2005/491"⟩, ⟨415, "DU/2014/1406"⟩, ⟨419, "DU/2014/1537"⟩, ⟨438, "DU/2014/94"⟩, ⟨469, "DU/2013/1382"⟩, ⟨580, "DU/2015/2115"⟩, ⟨583, "DU/2014/1411"⟩, ⟨584, "DU/2016/174"⟩, ⟨590, "DU/2014/712"⟩, ⟨591, "DU/2015/965"⟩, ⟨592, "DU/2014/158"⟩, ⟨593, "DU/2015/1011"⟩, ⟨593, "DU/2009/649"⟩, ⟨594, "DU/2013/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_615

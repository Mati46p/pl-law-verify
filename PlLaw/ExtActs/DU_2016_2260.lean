import PlLaw.Ext

/-! DU/2016/2260: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2260
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/121" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/687" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1098" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1451" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/1367" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2009/753" => .obowiazujacy
  | "DU/2010/1591" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2259"⟩, ⟨0, "DU/1964/296"⟩, ⟨0, "DU/1991/149"⟩, ⟨0, "DU/1991/464"⟩, ⟨0, "DU/1994/600"⟩, ⟨0, "DU/1997/687"⟩, ⟨0, "DU/1997/777"⟩, ⟨0, "DU/1998/576"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/306"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2001/18"⟩, ⟨0, "DU/2002/1956"⟩, ⟨0, "DU/2005/684"⟩, ⟨0, "DU/2006/61"⟩, ⟨0, "DU/2006/1829"⟩, ⟨0, "DU/2007/1379"⟩, ⟨0, "DU/2007/1367"⟩, ⟨0, "DU/2008/1505"⟩, ⟨0, "DU/2009/700"⟩, ⟨0, "DU/2009/1240"⟩, ⟨0, "DU/2010/1591"⟩, ⟨0, "DU/2011/1386"⟩, ⟨0, "DU/2014/932"⟩, ⟨0, "DU/2015/478"⟩, ⟨0, "DU/2016/1202"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/1981/122"⟩, ⟨5, "DU/1984/272"⟩, ⟨9, "DU/1991/149"⟩, ⟨9, "DU/1996/561"⟩, ⟨10, "DU/1991/444"⟩, ⟨10, "DU/1996/561"⟩, ⟨11, "DU/1991/464"⟩, ⟨17, "DU/1993/34"⟩, ⟨18, "DU/1994/398"⟩, ⟨21, "DU/1994/600"⟩, ⟨24, "DU/1994/627"⟩, ⟨27, "DU/1995/121"⟩, ⟨28, "DU/1996/561"⟩, ⟨81, "DU/2002/253"⟩, ⟨97, "DU/1997/43"⟩, ⟨107, "DU/1997/348"⟩, ⟨113, "DU/1997/484"⟩, ⟨121, "DU/1997/687"⟩, ⟨129, "DU/1997/741"⟩, ⟨185, "DU/1997/679"⟩, ⟨189, "DU/1997/777"⟩, ⟨189, "DU/2016/2259"⟩, ⟨190, "DU/1997/939"⟩, ⟨199, "DU/1997/943"⟩, ⟨208, "DU/1998/576"⟩, ⟨211, "DU/1998/872"⟩, ⟨214, "DU/1998/887"⟩, ⟨215, "DU/1998/1118"⟩, ⟨218, "DU/1999/932"⟩, ⟨226, "DU/2000/306"⟩, ⟨247, "DU/2016/2259"⟩, ⟨252, "DU/2000/1037"⟩, ⟨259, "DU/2000/1098"⟩, ⟨268, "DU/2000/1158"⟩, ⟨269, "DU/2001/18"⟩, ⟨272, "DU/2001/627"⟩, ⟨273, "DU/2000/1037"⟩, ⟨273, "DU/1996/561"⟩, ⟨281, "DU/2001/1451"⟩, ⟨282, "DU/2002/1178"⟩, ⟨283, "DU/2002/1287"⟩, ⟨285, "DU/2002/1800"⟩, ⟨288, "DU/2002/1956"⟩, ⟨289, "DU/2003/535"⟩, ⟨295, "DU/2003/594"⟩, ⟨299, "DU/2003/592"⟩, ⟨303, "DU/2004/880"⟩, ⟨308, "DU/1996/561"⟩, ⟨310, "DU/2004/1546"⟩, ⟨311, "DU/2005/114"⟩, ⟨312, "DU/2005/684"⟩, ⟨313, "DU/2005/1418"⟩, ⟨325, "DU/2005/1399"⟩, ⟨326, "DU/2006/61"⟩, ⟨331, "DU/2006/1119"⟩, ⟨332, "DU/2006/1592"⟩, ⟨338, "DU/2006/1829"⟩, ⟨339, "DU/2007/136"⟩, ⟨342, "DU/2007/590"⟩, ⟨345, "DU/1996/561"⟩, ⟨348, "DU/2007/905"⟩, ⟨349, "DU/2007/1379"⟩, ⟨354, "DU/2007/1219"⟩, ⟨359, "DU/2007/1367"⟩, ⟨368, "DU/2008/1109"⟩, ⟨374, "DU/2008/1505"⟩, ⟨374, "DU/2016/2259"⟩, ⟨375, "DU/2009/206"⟩, ⟨378, "DU/2009/753"⟩, ⟨379, "DU/2009/700"⟩, ⟨379, "DU/1997/44"⟩, ⟨380, "DU/2009/1070"⟩, ⟨381, "DU/2009/1240"⟩, ⟨394, "DU/2009/1540"⟩, ⟨397, "DU/2010/226"⟩, ⟨403, "DU/2010/618"⟩, ⟨412, "DU/2010/619"⟩, ⟨425, "DU/2010/963"⟩, ⟨426, "DU/2010/1591"⟩, ⟨427, "DU/2011/654"⟩, ⟨429, "DU/2016/2259"⟩, ⟨435, "DU/2011/789"⟩, ⟨435, "DU/1997/44"⟩, ⟨436, "DU/2011/1386"⟩, ⟨441, "DU/2013/1160"⟩, ⟨442, "DU/2014/40"⟩, ⟨443, "DU/2014/932"⟩, ⟨452, "DU/2015/478"⟩, ⟨455, "DU/2015/978"⟩, ⟨459, "DU/2015/1322"⟩, ⟨480, "DU/2015/1272"⟩, ⟨487, "DU/2016/781"⟩, ⟨497, "DU/2016/1202"⟩, ⟨502, "DU/2016/1933"⟩, ⟨512, "DU/2003/844"⟩, ⟨513, "DU/2008/1505"⟩, ⟨514, "DU/2003/844"⟩, ⟨516, "DU/2008/1505"⟩, ⟨517, "DU/2008/1505"⟩, ⟨517, "DU/2016/2261"⟩, ⟨518, "DU/2003/844"⟩, ⟨529, "DU/1960/168"⟩, ⟨559, "DU/1994/83"⟩, ⟨573, "DU/1992/86"⟩, ⟨588, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1229"⟩, ⟨0, "DU/2002/1672"⟩, ⟨0, "DU/2004/1001"⟩, ⟨0, "DU/2005/1365"⟩, ⟨0, "DU/2007/921"⟩, ⟨0, "DU/2010/615"⟩, ⟨0, "DU/2015/1890"⟩, ⟨6, "DU/1987/127"⟩, ⟨275, "DU/2001/804"⟩, ⟨280, "DU/2001/1229"⟩, ⟨284, "DU/2002/1672"⟩, ⟨302, "DU/2004/177"⟩, ⟨306, "DU/2004/1001"⟩, ⟨322, "DU/2005/1365"⟩, ⟨343, "DU/2007/921"⟩, ⟨402, "DU/2010/615"⟩, ⟨486, "DU/2015/1890"⟩, ⟨611, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2260

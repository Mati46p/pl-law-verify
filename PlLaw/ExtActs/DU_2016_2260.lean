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
  | "DU/2000/948" => .obowiazujacy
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
  | "DU/2015/337" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2259"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/1981/122"⟩, ⟨5, "DU/1984/272"⟩, ⟨9, "DU/1991/149"⟩, ⟨10, "DU/1991/444"⟩, ⟨11, "DU/1991/464"⟩, ⟨17, "DU/1993/34"⟩, ⟨18, "DU/1994/398"⟩, ⟨21, "DU/1994/600"⟩, ⟨24, "DU/1994/627"⟩, ⟨27, "DU/1995/121"⟩, ⟨28, "DU/1996/561"⟩, ⟨96, "DU/1997/43"⟩, ⟨106, "DU/1997/348"⟩, ⟨112, "DU/1997/484"⟩, ⟨120, "DU/1997/687"⟩, ⟨128, "DU/1997/741"⟩, ⟨183, "DU/1997/679"⟩, ⟨187, "DU/1997/777"⟩, ⟨188, "DU/1997/939"⟩, ⟨197, "DU/1997/943"⟩, ⟨206, "DU/1998/576"⟩, ⟨209, "DU/1998/872"⟩, ⟨212, "DU/1998/887"⟩, ⟨213, "DU/1998/1118"⟩, ⟨216, "DU/1999/932"⟩, ⟨224, "DU/2000/306"⟩, ⟨227, "DU/2000/948"⟩, ⟨245, "DU/2016/2259"⟩, ⟨250, "DU/2000/1037"⟩, ⟨257, "DU/2000/1098"⟩, ⟨266, "DU/2000/1158"⟩, ⟨267, "DU/2001/18"⟩, ⟨270, "DU/2001/627"⟩, ⟨279, "DU/2001/1451"⟩, ⟨280, "DU/2002/1178"⟩, ⟨281, "DU/2002/1287"⟩, ⟨283, "DU/2002/1800"⟩, ⟨286, "DU/2002/1956"⟩, ⟨287, "DU/2003/535"⟩, ⟨293, "DU/2003/594"⟩, ⟨297, "DU/2003/592"⟩, ⟨301, "DU/2004/880"⟩, ⟨308, "DU/2004/1546"⟩, ⟨309, "DU/2005/114"⟩, ⟨310, "DU/2005/684"⟩, ⟨311, "DU/2005/1418"⟩, ⟨323, "DU/2005/1399"⟩, ⟨324, "DU/2006/61"⟩, ⟨329, "DU/2006/1119"⟩, ⟨330, "DU/2006/1592"⟩, ⟨336, "DU/2006/1829"⟩, ⟨337, "DU/2007/136"⟩, ⟨340, "DU/2007/590"⟩, ⟨346, "DU/2007/905"⟩, ⟨347, "DU/2007/1379"⟩, ⟨352, "DU/2007/1219"⟩, ⟨357, "DU/2007/1367"⟩, ⟨366, "DU/2008/1109"⟩, ⟨372, "DU/2008/1505"⟩, ⟨373, "DU/2009/206"⟩, ⟨376, "DU/2009/753"⟩, ⟨377, "DU/2009/700"⟩, ⟨378, "DU/2009/1070"⟩, ⟨379, "DU/2009/1240"⟩, ⟨392, "DU/2009/1540"⟩, ⟨395, "DU/2010/226"⟩, ⟨401, "DU/2010/618"⟩, ⟨410, "DU/2010/619"⟩, ⟨423, "DU/2010/963"⟩, ⟨424, "DU/2010/1591"⟩, ⟨425, "DU/2011/654"⟩, ⟨433, "DU/2011/789"⟩, ⟨434, "DU/2011/1386"⟩, ⟨439, "DU/2013/1160"⟩, ⟨440, "DU/2014/40"⟩, ⟨441, "DU/2014/932"⟩, ⟨444, "DU/2015/337"⟩, ⟨450, "DU/2015/478"⟩, ⟨453, "DU/2015/978"⟩, ⟨457, "DU/2015/1322"⟩, ⟨478, "DU/2015/1272"⟩, ⟨485, "DU/2016/781"⟩, ⟨495, "DU/2016/1202"⟩, ⟨500, "DU/2016/1933"⟩, ⟨510, "DU/2003/844"⟩, ⟨511, "DU/2008/1505"⟩, ⟨512, "DU/2003/844"⟩, ⟨514, "DU/2008/1505"⟩, ⟨514, "DU/2016/2261"⟩, ⟨515, "DU/2008/1505"⟩, ⟨515, "DU/2016/2261"⟩, ⟨516, "DU/2003/844"⟩, ⟨528, "DU/1960/168"⟩, ⟨557, "DU/1994/83"⟩, ⟨571, "DU/1992/86"⟩, ⟨586, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1987/127"⟩, ⟨273, "DU/2001/804"⟩, ⟨278, "DU/2001/1229"⟩, ⟨282, "DU/2002/1672"⟩, ⟨300, "DU/2004/177"⟩, ⟨304, "DU/2004/1001"⟩, ⟨320, "DU/2005/1365"⟩, ⟨341, "DU/2007/921"⟩, ⟨400, "DU/2010/615"⟩, ⟨484, "DU/2015/1890"⟩, ⟨610, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2260

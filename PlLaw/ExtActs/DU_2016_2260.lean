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
def okRefs : List ExtRef := [⟨0, "DU/2016/2259"⟩, ⟨0, "DU/1964/296"⟩, ⟨0, "DU/1991/149"⟩, ⟨0, "DU/1991/464"⟩, ⟨0, "DU/1994/600"⟩, ⟨0, "DU/1997/687"⟩, ⟨0, "DU/1997/777"⟩, ⟨0, "DU/1998/576"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/306"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2001/18"⟩, ⟨0, "DU/2002/1956"⟩, ⟨0, "DU/2005/684"⟩, ⟨0, "DU/2006/61"⟩, ⟨0, "DU/2006/1829"⟩, ⟨0, "DU/2007/1379"⟩, ⟨0, "DU/2007/1367"⟩, ⟨0, "DU/2008/1505"⟩, ⟨0, "DU/2009/700"⟩, ⟨0, "DU/2009/1240"⟩, ⟨0, "DU/2010/1591"⟩, ⟨0, "DU/2011/1386"⟩, ⟨0, "DU/2014/932"⟩, ⟨0, "DU/2015/478"⟩, ⟨0, "DU/2016/1202"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/1981/122"⟩, ⟨5, "DU/1984/272"⟩, ⟨9, "DU/1991/149"⟩, ⟨9, "DU/1996/561"⟩, ⟨10, "DU/1991/444"⟩, ⟨10, "DU/1996/561"⟩, ⟨11, "DU/1991/464"⟩, ⟨17, "DU/1993/34"⟩, ⟨18, "DU/1994/398"⟩, ⟨21, "DU/1994/600"⟩, ⟨24, "DU/1994/627"⟩, ⟨27, "DU/1995/121"⟩, ⟨28, "DU/1996/561"⟩, ⟨72, "DU/2002/253"⟩, ⟨88, "DU/1997/43"⟩, ⟨98, "DU/1997/348"⟩, ⟨104, "DU/1997/484"⟩, ⟨112, "DU/1997/687"⟩, ⟨120, "DU/1997/741"⟩, ⟨176, "DU/1997/679"⟩, ⟨180, "DU/1997/777"⟩, ⟨180, "DU/2016/2259"⟩, ⟨181, "DU/1997/939"⟩, ⟨190, "DU/1997/943"⟩, ⟨199, "DU/1998/576"⟩, ⟨202, "DU/1998/872"⟩, ⟨205, "DU/1998/887"⟩, ⟨206, "DU/1998/1118"⟩, ⟨209, "DU/1999/932"⟩, ⟨217, "DU/2000/306"⟩, ⟨242, "DU/2000/1037"⟩, ⟨249, "DU/2000/1098"⟩, ⟨258, "DU/2000/1158"⟩, ⟨259, "DU/2001/18"⟩, ⟨262, "DU/2001/627"⟩, ⟨263, "DU/2000/1037"⟩, ⟨263, "DU/1996/561"⟩, ⟨271, "DU/2001/1451"⟩, ⟨272, "DU/2002/1178"⟩, ⟨273, "DU/2002/1287"⟩, ⟨275, "DU/2002/1800"⟩, ⟨278, "DU/2002/1956"⟩, ⟨279, "DU/2003/535"⟩, ⟨285, "DU/2003/594"⟩, ⟨289, "DU/2003/592"⟩, ⟨293, "DU/2004/880"⟩, ⟨298, "DU/1996/561"⟩, ⟨300, "DU/2004/1546"⟩, ⟨301, "DU/2005/114"⟩, ⟨302, "DU/2005/684"⟩, ⟨303, "DU/2005/1418"⟩, ⟨315, "DU/2005/1399"⟩, ⟨316, "DU/2006/61"⟩, ⟨321, "DU/2006/1119"⟩, ⟨322, "DU/2006/1592"⟩, ⟨328, "DU/2006/1829"⟩, ⟨329, "DU/2007/136"⟩, ⟨332, "DU/2007/590"⟩, ⟨335, "DU/1996/561"⟩, ⟨338, "DU/2007/905"⟩, ⟨339, "DU/2007/1379"⟩, ⟨344, "DU/2007/1219"⟩, ⟨349, "DU/2007/1367"⟩, ⟨358, "DU/2008/1109"⟩, ⟨364, "DU/2008/1505"⟩, ⟨364, "DU/2016/2259"⟩, ⟨365, "DU/2009/206"⟩, ⟨368, "DU/2009/753"⟩, ⟨369, "DU/2009/700"⟩, ⟨369, "DU/1997/44"⟩, ⟨370, "DU/2009/1070"⟩, ⟨371, "DU/2009/1240"⟩, ⟨384, "DU/2009/1540"⟩, ⟨387, "DU/2010/226"⟩, ⟨393, "DU/2010/618"⟩, ⟨402, "DU/2010/619"⟩, ⟨415, "DU/2010/963"⟩, ⟨416, "DU/2010/1591"⟩, ⟨417, "DU/2011/654"⟩, ⟨419, "DU/2016/2259"⟩, ⟨425, "DU/2011/789"⟩, ⟨425, "DU/1997/44"⟩, ⟨426, "DU/2011/1386"⟩, ⟨431, "DU/2013/1160"⟩, ⟨432, "DU/2014/40"⟩, ⟨433, "DU/2014/932"⟩, ⟨442, "DU/2015/478"⟩, ⟨445, "DU/2015/978"⟩, ⟨449, "DU/2015/1322"⟩, ⟨470, "DU/2015/1272"⟩, ⟨477, "DU/2016/781"⟩, ⟨487, "DU/2016/1202"⟩, ⟨492, "DU/2016/1933"⟩, ⟨502, "DU/2003/844"⟩, ⟨503, "DU/2008/1505"⟩, ⟨504, "DU/2003/844"⟩, ⟨506, "DU/2008/1505"⟩, ⟨507, "DU/2008/1505"⟩, ⟨507, "DU/2016/2261"⟩, ⟨508, "DU/2003/844"⟩, ⟨519, "DU/1960/168"⟩, ⟨549, "DU/1994/83"⟩, ⟨563, "DU/1992/86"⟩, ⟨578, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1229"⟩, ⟨0, "DU/2002/1672"⟩, ⟨0, "DU/2004/1001"⟩, ⟨0, "DU/2005/1365"⟩, ⟨0, "DU/2007/921"⟩, ⟨0, "DU/2010/615"⟩, ⟨0, "DU/2015/1890"⟩, ⟨6, "DU/1987/127"⟩, ⟨265, "DU/2001/804"⟩, ⟨270, "DU/2001/1229"⟩, ⟨274, "DU/2002/1672"⟩, ⟨292, "DU/2004/177"⟩, ⟨296, "DU/2004/1001"⟩, ⟨312, "DU/2005/1365"⟩, ⟨333, "DU/2007/921"⟩, ⟨392, "DU/2010/615"⟩, ⟨476, "DU/2015/1890"⟩, ⟨601, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2260

import PlLaw.Ext

/-! DU/2008/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2001/627"⟩, ⟨28, "DU/2015/478"⟩, ⟨56, "DU/2001/733"⟩, ⟨60, "DU/2001/733"⟩, ⟨61, "DU/2015/478"⟩, ⟨62, "DU/2014/1200"⟩, ⟨63, "DU/2015/478"⟩, ⟨69, "DU/2017/1566"⟩, ⟨81, "DU/2009/1240"⟩, ⟨93, "DU/1994/414"⟩, ⟨97, "DU/1994/414"⟩, ⟨98, "DU/1994/414"⟩, ⟨106, "DU/1995/654"⟩, ⟨138, "DU/2006/1844"⟩, ⟨138, "DU/1995/654"⟩, ⟨148, "DU/2004/1291"⟩, ⟨152, "DU/2006/1844"⟩, ⟨160, "DU/2004/535"⟩, ⟨179, "DU/2004/593"⟩, ⟨192, "DU/2001/627"⟩, ⟨195, "DU/2016/831"⟩, ⟨196, "DU/2009/1240"⟩, ⟨197, "DU/1990/95"⟩, ⟨197, "DU/2017/730"⟩, ⟨205, "DU/2015/478"⟩, ⟨243, "DU/2009/1240"⟩, ⟨253, "DU/2003/2255"⟩, ⟨258, "DU/2015/478"⟩, ⟨283, "DU/1964/93"⟩, ⟨290, "DU/2003/2255"⟩, ⟨291, "DU/2003/2255"⟩, ⟨292, "DU/2003/2255"⟩, ⟨294, "DU/2001/734"⟩, ⟨296, "DU/2019/1818"⟩, ⟨297, "DU/2019/1818"⟩, ⟨297, "DU/2001/734"⟩, ⟨306, "DU/2001/627"⟩, ⟨309, "DU/2002/1679"⟩, ⟨324, "DU/2013/21"⟩, ⟨336, "DU/2003/592"⟩, ⟨341, "DU/2001/627"⟩, ⟨342, "DU/1994/414"⟩, ⟨343, "DU/2015/1777"⟩, ⟨365, "DU/2001/627"⟩, ⟨376, "DU/2004/535"⟩, ⟨405, "DU/2004/1291"⟩, ⟨414, "DU/2004/535"⟩, ⟨417, "DU/2006/1658"⟩, ⟨428, "DU/2004/1291"⟩, ⟨429, "DU/1994/414"⟩, ⟨440, "DU/2004/1291"⟩, ⟨473, "DU/2019/2019"⟩, ⟨495, "DU/2004/535"⟩, ⟨515, "DU/1960/168"⟩, ⟨546, "DU/2009/1240"⟩, ⟨551, "DU/2024/1572"⟩, ⟨560, "DU/2017/1529"⟩, ⟨562, "DU/2011/1385"⟩, ⟨563, "DU/2009/1240"⟩, ⟨568, "DU/2011/1385"⟩, ⟨569, "DU/2011/1385"⟩, ⟨579, "DU/2016/1984"⟩, ⟨602, "DU/2001/627"⟩, ⟨604, "DU/2001/627"⟩, ⟨605, "DU/1996/622"⟩, ⟨606, "DU/1991/335"⟩, ⟨606, "DU/2018/646"⟩, ⟨607, "DU/2014/1200"⟩, ⟨608, "DU/2014/1200"⟩, ⟨609, "DU/1994/414"⟩, ⟨610, "DU/1991/351"⟩, ⟨612, "DU/1991/350"⟩, ⟨615, "DU/2015/478"⟩, ⟨618, "DU/2001/734"⟩, ⟨619, "DU/1997/348"⟩, ⟨620, "DU/2004/593"⟩, ⟨638, "DU/2001/627"⟩, ⟨642, "DU/1996/622"⟩, ⟨645, "DU/1991/335"⟩, ⟨646, "DU/1994/414"⟩, ⟨648, "DU/1991/350"⟩, ⟨651, "DU/2015/478"⟩, ⟨655, "DU/2001/734"⟩, ⟨656, "DU/1997/348"⟩, ⟨657, "DU/2004/593"⟩, ⟨660, "DU/1991/351"⟩, ⟨688, "DU/2005/565"⟩, ⟨695, "DU/2005/565"⟩, ⟨704, "DU/2018/1668"⟩, ⟨722, "DU/2015/478"⟩, ⟨726, "DU/2005/565"⟩, ⟨733, "DU/1995/439"⟩, ⟨739, "DU/2001/627"⟩, ⟨742, "DU/1996/622"⟩, ⟨744, "DU/2001/627"⟩, ⟨753, "DU/2005/565"⟩, ⟨757, "DU/2005/565"⟩, ⟨768, "DU/2005/565"⟩, ⟨772, "DU/2001/1148"⟩, ⟨775, "DU/2013/888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨781, "DU/1998/1121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1459

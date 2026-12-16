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
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/51" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2026/635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2001/627"⟩, ⟨27, "DU/2015/478"⟩, ⟨55, "DU/2001/733"⟩, ⟨60, "DU/2001/733"⟩, ⟨61, "DU/2015/478"⟩, ⟨62, "DU/2014/1200"⟩, ⟨63, "DU/2015/478"⟩, ⟨69, "DU/2017/1566"⟩, ⟨81, "DU/2009/1240"⟩, ⟨93, "DU/1994/414"⟩, ⟨97, "DU/1994/414"⟩, ⟨98, "DU/1994/414"⟩, ⟨107, "DU/1995/654"⟩, ⟨137, "DU/2006/1844"⟩, ⟨137, "DU/1995/654"⟩, ⟨147, "DU/2004/1291"⟩, ⟨159, "DU/2004/535"⟩, ⟨177, "DU/2004/593"⟩, ⟨190, "DU/2001/627"⟩, ⟨193, "DU/2016/831"⟩, ⟨194, "DU/2009/1240"⟩, ⟨195, "DU/1990/95"⟩, ⟨195, "DU/2017/730"⟩, ⟨203, "DU/2015/478"⟩, ⟨241, "DU/2009/1240"⟩, ⟨251, "DU/2003/2255"⟩, ⟨256, "DU/2015/478"⟩, ⟨282, "DU/1964/93"⟩, ⟨289, "DU/2003/2255"⟩, ⟨290, "DU/2003/2255"⟩, ⟨291, "DU/2003/2255"⟩, ⟨293, "DU/2001/734"⟩, ⟨295, "DU/2019/1818"⟩, ⟨296, "DU/2019/1818"⟩, ⟨296, "DU/2001/734"⟩, ⟨305, "DU/2001/627"⟩, ⟨308, "DU/2002/1679"⟩, ⟨323, "DU/2013/21"⟩, ⟨336, "DU/2003/592"⟩, ⟨341, "DU/2001/627"⟩, ⟨342, "DU/1994/414"⟩, ⟨343, "DU/2015/1777"⟩, ⟨365, "DU/2001/627"⟩, ⟨376, "DU/2004/535"⟩, ⟨404, "DU/2004/1291"⟩, ⟨413, "DU/2004/535"⟩, ⟨416, "DU/2006/1658"⟩, ⟨426, "DU/2004/1291"⟩, ⟨427, "DU/1994/414"⟩, ⟨438, "DU/2004/1291"⟩, ⟨471, "DU/2019/2019"⟩, ⟨514, "DU/1960/168"⟩, ⟨545, "DU/2009/1240"⟩, ⟨550, "DU/2024/1572"⟩, ⟨559, "DU/2017/1529"⟩, ⟨561, "DU/2011/1385"⟩, ⟨561, "DU/2009/1240"⟩, ⟨566, "DU/2011/1385"⟩, ⟨567, "DU/2011/1385"⟩, ⟨597, "DU/2001/627"⟩, ⟨599, "DU/2001/627"⟩, ⟨600, "DU/1996/622"⟩, ⟨601, "DU/1991/335"⟩, ⟨601, "DU/2018/646"⟩, ⟨602, "DU/2014/1200"⟩, ⟨603, "DU/2014/1200"⟩, ⟨604, "DU/1994/414"⟩, ⟨605, "DU/1991/351"⟩, ⟨607, "DU/1991/350"⟩, ⟨610, "DU/2015/478"⟩, ⟨613, "DU/2001/734"⟩, ⟨614, "DU/1997/348"⟩, ⟨615, "DU/2004/593"⟩, ⟨633, "DU/2001/627"⟩, ⟨638, "DU/1996/622"⟩, ⟨642, "DU/1991/335"⟩, ⟨643, "DU/1994/414"⟩, ⟨645, "DU/1991/350"⟩, ⟨648, "DU/2015/478"⟩, ⟨653, "DU/2001/734"⟩, ⟨654, "DU/1997/348"⟩, ⟨655, "DU/2004/593"⟩, ⟨658, "DU/1991/351"⟩, ⟨683, "DU/2005/565"⟩, ⟨689, "DU/2005/565"⟩, ⟨698, "DU/2018/1668"⟩, ⟨716, "DU/2015/478"⟩, ⟨720, "DU/2005/565"⟩, ⟨726, "DU/1995/439"⟩, ⟨732, "DU/2001/627"⟩, ⟨735, "DU/1996/622"⟩, ⟨738, "DU/2001/627"⟩, ⟨746, "DU/2005/565"⟩, ⟨750, "DU/2005/565"⟩, ⟨760, "DU/2005/565"⟩, ⟨764, "DU/2001/1148"⟩, ⟨767, "DU/2013/888"⟩, ⟨774, "DU/2008/1459"⟩, ⟨786, "DU/2026/635"⟩, ⟨790, "DU/2019/51"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1459

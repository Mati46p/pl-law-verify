import PlLaw.Ext

/-! DU/2025/621: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_621
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2025/620"⟩, ⟨7, "DU/2003/873"⟩, ⟨8, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨30, "DU/2003/1608"⟩, ⟨31, "DU/2003/1608"⟩, ⟨41, "DU/2006/1043"⟩, ⟨42, "DU/2006/1043"⟩, ⟨43, "DU/2006/1043"⟩, ⟨44, "DU/2006/1043"⟩, ⟨45, "DU/2006/1043"⟩, ⟨53, "DU/2003/1176"⟩, ⟨54, "DU/2013/1650"⟩, ⟨57, "DU/2013/1650"⟩, ⟨58, "DU/2013/1650"⟩, ⟨60, "DU/2013/1650"⟩, ⟨61, "DU/2013/1650"⟩, ⟨62, "DU/2013/1650"⟩, ⟨63, "DU/2013/1650"⟩, ⟨64, "DU/2013/1650"⟩, ⟨65, "DU/2013/1650"⟩, ⟨71, "DU/2013/1650"⟩, ⟨72, "DU/2013/1650"⟩, ⟨73, "DU/2013/1650"⟩, ⟨74, "DU/2013/1650"⟩, ⟨80, "DU/2017/59"⟩, ⟨81, "DU/2018/1668"⟩, ⟨102, "DU/1991/234"⟩, ⟨105, "DU/2025/620"⟩, ⟨106, "DU/2025/620"⟩, ⟨141, "DU/1998/887"⟩, ⟨156, "DU/1960/168"⟩, ⟨160, "DU/1960/168"⟩, ⟨161, "DU/1960/168"⟩, ⟨164, "DU/2025/620"⟩, ⟨166, "DU/2025/620"⟩, ⟨167, "DU/2025/620"⟩, ⟨167, "DU/1960/168"⟩, ⟨180, "DU/1995/439"⟩, ⟨220, "DU/1960/168"⟩, ⟨228, "DU/1997/553"⟩, ⟨229, "DU/1997/553"⟩, ⟨230, "DU/1997/553"⟩, ⟨240, "DU/1997/553"⟩, ⟨241, "DU/2013/1650"⟩, ⟨262, "DU/1995/439"⟩, ⟨271, "DU/2025/620"⟩, ⟨273, "DU/1995/654"⟩, ⟨298, "DU/2025/620"⟩, ⟨299, "DU/2025/620"⟩, ⟨302, "DU/2025/620"⟩, ⟨303, "DU/2013/1650"⟩, ⟨314, "DU/2013/1650"⟩, ⟨321, "DU/2013/1650"⟩, ⟨339, "DU/2006/1658"⟩, ⟨340, "DU/2018/1162"⟩, ⟨341, "DU/2023/1501"⟩, ⟨348, "DU/2006/1658"⟩, ⟨349, "DU/2018/1162"⟩, ⟨386, "DU/2025/620"⟩, ⟨402, "DU/2025/620"⟩, ⟨404, "DU/1974/141"⟩, ⟨404, "DU/2013/1291"⟩, ⟨406, "DU/2007/589"⟩, ⟨411, "DU/2003/1608"⟩, ⟨419, "DU/1995/654"⟩, ⟨420, "DU/1974/141"⟩, ⟨431, "DU/2000/1037"⟩, ⟨437, "DU/2018/646"⟩, ⟨444, "DU/2016/868"⟩, ⟨445, "DU/1995/654"⟩, ⟨456, "DU/2000/1037"⟩, ⟨459, "DU/2000/1037"⟩, ⟨467, "DU/1995/439"⟩, ⟨476, "DU/2013/1650"⟩, ⟨559, "DU/2025/620"⟩, ⟨576, "DU/1995/439"⟩, ⟨598, "DU/1995/439"⟩, ⟨623, "DU/1995/439"⟩, ⟨629, "DU/1960/168"⟩, ⟨632, "DU/1960/168"⟩, ⟨633, "DU/2025/620"⟩, ⟨634, "DU/2025/620"⟩, ⟨634, "DU/1960/168"⟩, ⟨635, "DU/1960/168"⟩, ⟨639, "DU/2025/620"⟩, ⟨653, "DU/2007/589"⟩, ⟨659, "DU/2025/620"⟩, ⟨660, "DU/2025/620"⟩, ⟨665, "DU/2025/620"⟩, ⟨666, "DU/2013/1650"⟩, ⟨668, "DU/2025/620"⟩, ⟨677, "DU/2005/565"⟩, ⟨678, "DU/2023/1234"⟩, ⟨681, "DU/2005/565"⟩, ⟨696, "DU/2005/565"⟩, ⟨707, "DU/2005/565"⟩, ⟨708, "DU/1960/168"⟩, ⟨709, "DU/2025/620"⟩, ⟨709, "DU/1960/168"⟩, ⟨714, "DU/1960/168"⟩, ⟨730, "DU/2025/620"⟩, ⟨741, "DU/1997/553"⟩, ⟨747, "DU/1991/350"⟩, ⟨750, "DU/1998/887"⟩, ⟨758, "DU/2013/1650"⟩, ⟨760, "DU/2013/1650"⟩, ⟨762, "DU/2018/647"⟩, ⟨785, "DU/2013/1650"⟩, ⟨786, "DU/2016/868"⟩, ⟨793, "DU/2006/709"⟩, ⟨795, "DU/2006/708"⟩, ⟨810, "DU/2022/1812"⟩, ⟨817, "DU/2003/873"⟩, ⟨853, "DU/2009/1240"⟩, ⟨862, "DU/1997/152"⟩, ⟨862, "DU/2009/1708"⟩, ⟨863, "DU/2011/1039"⟩, ⟨863, "DU/2011/1038"⟩, ⟨890, "DU/2009/1240"⟩, ⟨917, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨933, "DU/2004/1001"⟩, ⟨935, "DU/2004/1001"⟩, ⟨936, "DU/2004/1001"⟩, ⟨937, "DU/2004/1001"⟩, ⟨939, "DU/2004/1001"⟩, ⟨940, "DU/2004/1001"⟩, ⟨941, "DU/2004/1001"⟩, ⟨944, "DU/2004/1001"⟩, ⟨948, "DU/2004/1001"⟩, ⟨951, "DU/2004/1001"⟩, ⟨957, "DU/2004/1001"⟩, ⟨958, "DU/2004/1001"⟩, ⟨961, "DU/2004/1001"⟩, ⟨962, "DU/2004/1001"⟩, ⟨963, "DU/2004/1001"⟩, ⟨964, "DU/2004/1001"⟩, ⟨965, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_621

import PlLaw.Ext

/-! DU/2022/583: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_583
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2025/1794" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | "DU/2026/426" => .obowiazujacy
  | "DU/2026/635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2009/1240"⟩, ⟨29, "DU/2009/1240"⟩, ⟨31, "DU/2009/1240"⟩, ⟨56, "DU/2009/1240"⟩, ⟨66, "DU/2009/1240"⟩, ⟨67, "DU/2009/1240"⟩, ⟨69, "DU/2009/1240"⟩, ⟨70, "DU/2009/1240"⟩, ⟨72, "DU/2009/1240"⟩, ⟨73, "DU/2009/1240"⟩, ⟨74, "DU/2009/1240"⟩, ⟨114, "DU/2009/1240"⟩, ⟨118, "DU/1997/484"⟩, ⟨122, "DU/1994/627"⟩, ⟨134, "DU/2009/1240"⟩, ⟨135, "DU/2009/1240"⟩, ⟨142, "DU/2018/646"⟩, ⟨144, "DU/1997/484"⟩, ⟨156, "DU/2009/1240"⟩, ⟨165, "DU/1997/484"⟩, ⟨168, "DU/1997/484"⟩, ⟨170, "DU/1994/627"⟩, ⟨205, "DU/2003/1176"⟩, ⟨205, "DU/2016/65"⟩, ⟨242, "DU/2018/1668"⟩, ⟨264, "DU/2018/1668"⟩, ⟨273, "DU/2001/1371"⟩, ⟨290, "DU/2013/1650"⟩, ⟨301, "DU/2003/1176"⟩, ⟨304, "DU/2013/1650"⟩, ⟨304, "DU/2003/1176"⟩, ⟨319, "DU/1960/168"⟩, ⟨353, "DU/2013/1650"⟩, ⟨355, "DU/2003/1176"⟩, ⟨363, "DU/2010/1427"⟩, ⟨365, "DU/2010/1427"⟩, ⟨377, "DU/2010/1427"⟩, ⟨379, "DU/2010/1427"⟩, ⟨383, "DU/2013/1650"⟩, ⟨388, "DU/2013/1650"⟩, ⟨395, "DU/2013/1650"⟩, ⟨400, "DU/1960/168"⟩, ⟨407, "DU/1960/168"⟩, ⟨409, "DU/2003/1176"⟩, ⟨410, "DU/2013/1650"⟩, ⟨412, "DU/2006/1635"⟩, ⟨420, "DU/1960/168"⟩, ⟨465, "DU/2017/2203"⟩, ⟨466, "DU/2020/568"⟩, ⟨466, "DU/2021/2368"⟩, ⟨467, "DU/2020/568"⟩, ⟨467, "DU/2017/2203"⟩, ⟨467, "DU/1991/425"⟩, ⟨468, "DU/2017/2203"⟩, ⟨469, "DU/2020/568"⟩, ⟨469, "DU/2021/2368"⟩, ⟨470, "DU/2020/568"⟩, ⟨470, "DU/2017/2203"⟩, ⟨470, "DU/1991/425"⟩, ⟨473, "DU/2017/59"⟩, ⟨474, "DU/1994/414"⟩, ⟨482, "DU/2017/2203"⟩, ⟨488, "DU/2017/59"⟩, ⟨489, "DU/2017/59"⟩, ⟨490, "DU/2017/59"⟩, ⟨493, "DU/2017/59"⟩, ⟨494, "DU/2017/59"⟩, ⟨502, "DU/2017/59"⟩, ⟨504, "DU/2017/59"⟩, ⟨507, "DU/2017/59"⟩, ⟨510, "DU/2017/59"⟩, ⟨512, "DU/2017/59"⟩, ⟨514, "DU/2017/59"⟩, ⟨515, "DU/2017/59"⟩, ⟨516, "DU/2017/59"⟩, ⟨520, "DU/1982/19"⟩, ⟨522, "DU/1982/19"⟩, ⟨524, "DU/2017/59"⟩, ⟨524, "DU/2008/1458"⟩, ⟨526, "DU/2017/59"⟩, ⟨526, "DU/2008/1458"⟩, ⟨528, "DU/2009/800"⟩, ⟨528, "DU/1982/19"⟩, ⟨529, "DU/2017/59"⟩, ⟨532, "DU/2009/800"⟩, ⟨533, "DU/2017/59"⟩, ⟨550, "DU/1990/179"⟩, ⟨551, "DU/1990/462"⟩, ⟨552, "DU/1991/400"⟩, ⟨553, "DU/2016/1947"⟩, ⟨554, "DU/2018/138"⟩, ⟨556, "DU/1990/179"⟩, ⟨557, "DU/1990/462"⟩, ⟨558, "DU/1991/400"⟩, ⟨559, "DU/2016/1947"⟩, ⟨560, "DU/2018/138"⟩, ⟨561, "DU/2002/676"⟩, ⟨572, "DU/2004/2135"⟩, ⟨574, "DU/2001/1381"⟩, ⟨577, "DU/2005/1485"⟩, ⟨578, "DU/2005/1485"⟩, ⟨579, "DU/2002/1204"⟩, ⟨580, "DU/2001/1381"⟩, ⟨586, "DU/2001/1381"⟩, ⟨588, "DU/2001/1381"⟩, ⟨589, "DU/2001/1381"⟩, ⟨594, "DU/2009/1240"⟩, ⟨601, "DU/1998/887"⟩, ⟨609, "DU/1998/887"⟩, ⟨618, "DU/1997/553"⟩, ⟨619, "DU/1997/553"⟩, ⟨620, "DU/1997/553"⟩, ⟨621, "DU/1997/553"⟩, ⟨663, "DU/2009/1240"⟩, ⟨664, "DU/2009/1240"⟩, ⟨672, "DU/2018/2161"⟩, ⟨674, "DU/2021/255"⟩, ⟨675, "DU/2009/1240"⟩, ⟨676, "DU/2009/1240"⟩, ⟨687, "DU/2026/203"⟩, ⟨694, "DU/2026/635"⟩, ⟨722, "DU/2026/426"⟩, ⟨729, "DU/2025/620"⟩, ⟨753, "DU/2022/583"⟩, ⟨753, "DU/2024/854"⟩, ⟨757, "DU/2025/1794"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_583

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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2009/1240"⟩, ⟨29, "DU/2009/1240"⟩, ⟨33, "DU/2009/1240"⟩, ⟨35, "DU/2009/1240"⟩, ⟨62, "DU/2009/1240"⟩, ⟨74, "DU/2009/1240"⟩, ⟨75, "DU/2009/1240"⟩, ⟨78, "DU/2009/1240"⟩, ⟨79, "DU/2009/1240"⟩, ⟨81, "DU/2009/1240"⟩, ⟨82, "DU/2009/1240"⟩, ⟨83, "DU/2009/1240"⟩, ⟨126, "DU/2009/1240"⟩, ⟨133, "DU/1997/484"⟩, ⟨138, "DU/1994/627"⟩, ⟨150, "DU/2009/1240"⟩, ⟨151, "DU/2009/1240"⟩, ⟨158, "DU/2018/646"⟩, ⟨160, "DU/1997/484"⟩, ⟨173, "DU/2009/1240"⟩, ⟨183, "DU/1997/484"⟩, ⟨186, "DU/1997/484"⟩, ⟨188, "DU/1994/627"⟩, ⟨223, "DU/2003/1176"⟩, ⟨224, "DU/2016/65"⟩, ⟨261, "DU/2018/1668"⟩, ⟨283, "DU/2018/1668"⟩, ⟨292, "DU/2001/1371"⟩, ⟨310, "DU/2013/1650"⟩, ⟨321, "DU/2003/1176"⟩, ⟨325, "DU/2013/1650"⟩, ⟨326, "DU/2003/1176"⟩, ⟨341, "DU/1960/168"⟩, ⟨376, "DU/2013/1650"⟩, ⟨379, "DU/2003/1176"⟩, ⟨388, "DU/2010/1427"⟩, ⟨398, "DU/2010/1427"⟩, ⟨399, "DU/2010/1427"⟩, ⟨401, "DU/2010/1427"⟩, ⟨415, "DU/2010/1427"⟩, ⟨417, "DU/2010/1427"⟩, ⟨420, "DU/2013/1650"⟩, ⟨425, "DU/2013/1650"⟩, ⟨431, "DU/2013/1650"⟩, ⟨436, "DU/1960/168"⟩, ⟨443, "DU/1960/168"⟩, ⟨445, "DU/2003/1176"⟩, ⟨446, "DU/2013/1650"⟩, ⟨448, "DU/2006/1635"⟩, ⟨457, "DU/1960/168"⟩, ⟨502, "DU/2017/2203"⟩, ⟨503, "DU/2020/568"⟩, ⟨503, "DU/2021/2368"⟩, ⟨504, "DU/2020/568"⟩, ⟨504, "DU/2017/2203"⟩, ⟨504, "DU/1991/425"⟩, ⟨505, "DU/2017/2203"⟩, ⟨506, "DU/2020/568"⟩, ⟨506, "DU/2021/2368"⟩, ⟨507, "DU/2020/568"⟩, ⟨507, "DU/2017/2203"⟩, ⟨507, "DU/1991/425"⟩, ⟨510, "DU/2017/59"⟩, ⟨511, "DU/1994/414"⟩, ⟨519, "DU/2017/2203"⟩, ⟨525, "DU/2017/59"⟩, ⟨526, "DU/2017/59"⟩, ⟨527, "DU/2017/59"⟩, ⟨529, "DU/2017/59"⟩, ⟨530, "DU/2017/59"⟩, ⟨535, "DU/2017/59"⟩, ⟨537, "DU/2017/59"⟩, ⟨540, "DU/2017/59"⟩, ⟨542, "DU/2017/59"⟩, ⟨544, "DU/2017/59"⟩, ⟨546, "DU/2017/59"⟩, ⟨547, "DU/2017/59"⟩, ⟨548, "DU/2017/59"⟩, ⟨552, "DU/1982/19"⟩, ⟨553, "DU/1982/19"⟩, ⟨554, "DU/2017/59"⟩, ⟨554, "DU/2008/1458"⟩, ⟨555, "DU/2017/59"⟩, ⟨555, "DU/2008/1458"⟩, ⟨557, "DU/2009/800"⟩, ⟨557, "DU/1982/19"⟩, ⟨558, "DU/2017/59"⟩, ⟨561, "DU/2009/800"⟩, ⟨562, "DU/2017/59"⟩, ⟨579, "DU/1990/179"⟩, ⟨580, "DU/1990/462"⟩, ⟨581, "DU/1991/400"⟩, ⟨582, "DU/2016/1947"⟩, ⟨583, "DU/2018/138"⟩, ⟨585, "DU/1990/179"⟩, ⟨586, "DU/1990/462"⟩, ⟨587, "DU/1991/400"⟩, ⟨588, "DU/2016/1947"⟩, ⟨589, "DU/2018/138"⟩, ⟨590, "DU/2002/676"⟩, ⟨601, "DU/2004/2135"⟩, ⟨603, "DU/2001/1381"⟩, ⟨606, "DU/2005/1485"⟩, ⟨607, "DU/2005/1485"⟩, ⟨608, "DU/2002/1204"⟩, ⟨609, "DU/2001/1381"⟩, ⟨615, "DU/2001/1381"⟩, ⟨617, "DU/2001/1381"⟩, ⟨618, "DU/2001/1381"⟩, ⟨623, "DU/2009/1240"⟩, ⟨630, "DU/1998/887"⟩, ⟨638, "DU/1998/887"⟩, ⟨647, "DU/1997/553"⟩, ⟨648, "DU/1997/553"⟩, ⟨649, "DU/1997/553"⟩, ⟨650, "DU/1997/553"⟩, ⟨714, "DU/2009/1240"⟩, ⟨715, "DU/2009/1240"⟩, ⟨722, "DU/2018/2161"⟩, ⟨724, "DU/2021/255"⟩, ⟨725, "DU/2009/1240"⟩, ⟨726, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_583

import PlLaw.Ext

/-! DU/2022/1967: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1967
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/348"⟩, ⟨40, "DU/2023/295"⟩, ⟨69, "DU/1994/388"⟩, ⟨69, "DU/2001/27"⟩, ⟨73, "DU/2004/593"⟩, ⟨74, "DU/2004/593"⟩, ⟨75, "DU/2011/887"⟩, ⟨76, "DU/2017/59"⟩, ⟨77, "DU/2018/1668"⟩, ⟨78, "DU/2011/235"⟩, ⟨79, "DU/1989/155"⟩, ⟨80, "DU/1991/493"⟩, ⟨81, "DU/1983/173"⟩, ⟨82, "DU/2021/2490"⟩, ⟨83, "DU/2004/593"⟩, ⟨84, "DU/2004/593"⟩, ⟨85, "DU/2003/1143"⟩, ⟨86, "DU/2003/1143"⟩, ⟨87, "DU/1997/776"⟩, ⟨88, "DU/2003/873"⟩, ⟨89, "DU/2006/651"⟩, ⟨90, "DU/1991/234"⟩, ⟨91, "DU/1997/681"⟩, ⟨92, "DU/2010/857"⟩, ⟨94, "DU/2022/202"⟩, ⟨95, "DU/2022/1692"⟩, ⟨96, "DU/2022/2687"⟩, ⟨130, "DU/1997/553"⟩, ⟨134, "DU/2012/1529"⟩, ⟨154, "DU/2007/905"⟩, ⟨237, "DU/2023/295"⟩, ⟨264, "DU/1997/553"⟩, ⟨264, "DU/2022/1967"⟩, ⟨323, "DU/1997/553"⟩, ⟨323, "DU/2022/1967"⟩, ⟨328, "DU/2002/1204"⟩, ⟨345, "DU/1960/168"⟩, ⟨371, "DU/2008/1459"⟩, ⟨382, "DU/2022/1692"⟩, ⟨383, "DU/2022/1477"⟩, ⟨390, "DU/2013/1650"⟩, ⟨392, "DU/2006/1043"⟩, ⟨402, "DU/2002/1204"⟩, ⟨404, "DU/2023/1234"⟩, ⟨405, "DU/2023/1234"⟩, ⟨406, "DU/2008/1459"⟩, ⟨408, "DU/1996/622"⟩, ⟨410, "DU/2003/2255"⟩, ⟨411, "DU/2016/195"⟩, ⟨412, "DU/2022/1"⟩, ⟨413, "DU/2001/734"⟩, ⟨414, "DU/2010/1427"⟩, ⟨420, "DU/2008/1459"⟩, ⟨426, "DU/2003/2255"⟩, ⟨427, "DU/2019/1818"⟩, ⟨432, "DU/2008/1459"⟩, ⟨433, "DU/2001/627"⟩, ⟨434, "DU/2008/1459"⟩, ⟨462, "DU/2002/1204"⟩, ⟨464, "DU/2008/1459"⟩, ⟨478, "DU/1960/168"⟩, ⟨479, "DU/2022/1692"⟩, ⟨479, "DU/1997/553"⟩, ⟨480, "DU/2020/568"⟩, ⟨489, "DU/2023/295"⟩, ⟨492, "DU/2023/2760"⟩, ⟨550, "DU/2020/568"⟩, ⟨556, "DU/2020/568"⟩, ⟨568, "DU/1992/86"⟩, ⟨572, "DU/2007/905"⟩, ⟨574, "DU/2021/255"⟩, ⟨586, "DU/2009/1240"⟩, ⟨587, "DU/2009/1240"⟩, ⟨588, "DU/2009/1240"⟩, ⟨591, "DU/2007/590"⟩, ⟨591, "DU/2000/1037"⟩, ⟨597, "DU/1997/484"⟩, ⟨607, "DU/1997/939"⟩, ⟨614, "DU/1964/93"⟩, ⟨616, "DU/2007/590"⟩, ⟨618, "DU/1997/484"⟩, ⟨631, "DU/2001/1148"⟩, ⟨686, "DU/2022/2236"⟩, ⟨693, "DU/2016/1947"⟩, ⟨694, "DU/2016/1947"⟩, ⟨699, "DU/2005/565"⟩, ⟨753, "DU/2001/627"⟩, ⟨764, "DU/2001/627"⟩, ⟨775, "DU/1960/168"⟩, ⟨782, "DU/2001/627"⟩, ⟨798, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1967

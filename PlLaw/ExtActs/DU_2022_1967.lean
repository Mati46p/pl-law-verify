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
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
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
  | "DU/2025/290" => .obowiazujacy
  | "DU/2025/759" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/348"⟩, ⟨40, "DU/2023/295"⟩, ⟨63, "DU/1994/388"⟩, ⟨63, "DU/2001/27"⟩, ⟨67, "DU/2004/593"⟩, ⟨68, "DU/2004/593"⟩, ⟨69, "DU/2011/887"⟩, ⟨70, "DU/2017/59"⟩, ⟨71, "DU/2018/1668"⟩, ⟨72, "DU/2011/235"⟩, ⟨73, "DU/1989/155"⟩, ⟨74, "DU/1991/493"⟩, ⟨75, "DU/1983/173"⟩, ⟨76, "DU/2021/2490"⟩, ⟨77, "DU/2004/593"⟩, ⟨78, "DU/2004/593"⟩, ⟨79, "DU/2003/1143"⟩, ⟨80, "DU/2003/1143"⟩, ⟨81, "DU/1997/776"⟩, ⟨82, "DU/2003/873"⟩, ⟨83, "DU/2006/651"⟩, ⟨84, "DU/1991/234"⟩, ⟨85, "DU/1997/681"⟩, ⟨86, "DU/2010/857"⟩, ⟨88, "DU/2022/202"⟩, ⟨89, "DU/2022/1692"⟩, ⟨90, "DU/2022/2687"⟩, ⟨124, "DU/1997/553"⟩, ⟨128, "DU/2012/1529"⟩, ⟨148, "DU/2007/905"⟩, ⟨168, "DU/1997/553"⟩, ⟨189, "DU/1997/553"⟩, ⟨223, "DU/2023/295"⟩, ⟨237, "DU/1997/553"⟩, ⟨250, "DU/1997/553"⟩, ⟨250, "DU/2022/1967"⟩, ⟨310, "DU/1997/553"⟩, ⟨310, "DU/2022/1967"⟩, ⟨315, "DU/2002/1204"⟩, ⟨331, "DU/1960/168"⟩, ⟨359, "DU/2008/1459"⟩, ⟨370, "DU/2022/1692"⟩, ⟨371, "DU/2022/1477"⟩, ⟨378, "DU/2013/1650"⟩, ⟨380, "DU/2006/1043"⟩, ⟨389, "DU/2002/1204"⟩, ⟨391, "DU/2023/1234"⟩, ⟨392, "DU/2023/1234"⟩, ⟨393, "DU/2008/1459"⟩, ⟨395, "DU/1996/622"⟩, ⟨397, "DU/2003/2255"⟩, ⟨398, "DU/2016/195"⟩, ⟨399, "DU/2022/1"⟩, ⟨400, "DU/2001/734"⟩, ⟨401, "DU/2010/1427"⟩, ⟨407, "DU/2008/1459"⟩, ⟨413, "DU/2003/2255"⟩, ⟨414, "DU/2019/1818"⟩, ⟨419, "DU/2008/1459"⟩, ⟨420, "DU/2001/627"⟩, ⟨421, "DU/2008/1459"⟩, ⟨448, "DU/2002/1204"⟩, ⟨450, "DU/2008/1459"⟩, ⟨464, "DU/1960/168"⟩, ⟨465, "DU/2022/1692"⟩, ⟨465, "DU/1997/553"⟩, ⟨466, "DU/2020/568"⟩, ⟨476, "DU/2023/295"⟩, ⟨479, "DU/2023/2760"⟩, ⟨527, "DU/2020/568"⟩, ⟨533, "DU/2020/568"⟩, ⟨543, "DU/1992/86"⟩, ⟨549, "DU/2021/255"⟩, ⟨562, "DU/2009/1240"⟩, ⟨563, "DU/2009/1240"⟩, ⟨564, "DU/2009/1240"⟩, ⟨567, "DU/2007/590"⟩, ⟨567, "DU/2000/1037"⟩, ⟨573, "DU/1997/484"⟩, ⟨583, "DU/1997/939"⟩, ⟨591, "DU/1964/93"⟩, ⟨593, "DU/2007/590"⟩, ⟨595, "DU/1997/484"⟩, ⟨608, "DU/2001/1148"⟩, ⟨649, "DU/2022/2236"⟩, ⟨656, "DU/2016/1947"⟩, ⟨657, "DU/2016/1947"⟩, ⟨662, "DU/2005/565"⟩, ⟨717, "DU/2001/627"⟩, ⟨728, "DU/2001/627"⟩, ⟨738, "DU/1960/168"⟩, ⟨745, "DU/2001/627"⟩, ⟨757, "DU/2003/535"⟩, ⟨761, "DU/2023/2760"⟩, ⟨766, "DU/2015/1223"⟩, ⟨767, "DU/2022/1692"⟩, ⟨768, "DU/2008/1459"⟩, ⟨769, "DU/2009/11"⟩, ⟨772, "DU/2025/759"⟩, ⟨773, "DU/2025/290"⟩, ⟨775, "DU/2006/1200"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1967

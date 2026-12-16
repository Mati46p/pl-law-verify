import PlLaw.Ext

/-! DU/2010/675: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_675
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1019" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2024/1221"⟩, ⟨12, "DU/2016/1920"⟩, ⟨12, "DU/2009/100"⟩, ⟨15, "DU/1997/348"⟩, ⟨19, "DU/2007/590"⟩, ⟨23, "DU/1985/60"⟩, ⟨28, "DU/1994/414"⟩, ⟨41, "DU/2024/1221"⟩, ⟨47, "DU/2009/1240"⟩, ⟨62, "DU/2009/1240"⟩, ⟨64, "DU/2009/1240"⟩, ⟨76, "DU/2024/1221"⟩, ⟨93, "DU/2009/1240"⟩, ⟨93, "DU/2024/1221"⟩, ⟨97, "DU/2024/1221"⟩, ⟨98, "DU/2024/1221"⟩, ⟨103, "DU/2016/1920"⟩, ⟨106, "DU/2024/1221"⟩, ⟨117, "DU/1997/348"⟩, ⟨123, "DU/2024/1221"⟩, ⟨127, "DU/2009/1240"⟩, ⟨129, "DU/2020/568"⟩, ⟨137, "DU/2017/2184"⟩, ⟨138, "DU/2021/2333"⟩, ⟨139, "DU/2024/1221"⟩, ⟨141, "DU/2021/2333"⟩, ⟨152, "DU/2009/1240"⟩, ⟨177, "DU/2024/1221"⟩, ⟨181, "DU/1964/296"⟩, ⟨195, "DU/2024/1221"⟩, ⟨207, "DU/2024/1221"⟩, ⟨211, "DU/2024/1221"⟩, ⟨223, "DU/2005/565"⟩, ⟨228, "DU/2005/565"⟩, ⟨233, "DU/2005/565"⟩, ⟨254, "DU/2009/1240"⟩, ⟨261, "DU/2024/1221"⟩, ⟨287, "DU/2024/1221"⟩, ⟨291, "DU/2024/1221"⟩, ⟨320, "DU/1991/444"⟩, ⟨321, "DU/1985/60"⟩, ⟨328, "DU/2024/1221"⟩, ⟨335, "DU/1989/163"⟩, ⟨341, "DU/1985/60"⟩, ⟨344, "DU/1985/60"⟩, ⟨346, "DU/1985/60"⟩, ⟨347, "DU/2007/590"⟩, ⟨371, "DU/2001/627"⟩, ⟨372, "DU/2001/627"⟩, ⟨373, "DU/1991/335"⟩, ⟨374, "DU/2001/627"⟩, ⟨377, "DU/2024/1221"⟩, ⟨379, "DU/2001/627"⟩, ⟨385, "DU/2001/627"⟩, ⟨388, "DU/2002/1360"⟩, ⟨390, "DU/1991/335"⟩, ⟨391, "DU/2001/627"⟩, ⟨392, "DU/1985/49"⟩, ⟨393, "DU/2001/627"⟩, ⟨393, "DU/2002/1360"⟩, ⟨395, "DU/2001/627"⟩, ⟨396, "DU/1991/335"⟩, ⟨397, "DU/2001/627"⟩, ⟨397, "DU/2002/1360"⟩, ⟨398, "DU/2001/627"⟩, ⟨442, "DU/1989/163"⟩, ⟨444, "DU/2023/1234"⟩, ⟨462, "DU/2005/565"⟩, ⟨476, "DU/2024/1221"⟩, ⟨499, "DU/1997/741"⟩, ⟨509, "DU/2024/1221"⟩, ⟨515, "DU/2024/1221"⟩, ⟨521, "DU/1960/168"⟩, ⟨532, "DU/1994/414"⟩, ⟨541, "DU/1964/93"⟩, ⟨543, "DU/2024/1221"⟩, ⟨546, "DU/2003/789"⟩, ⟨547, "DU/2024/1221"⟩, ⟨549, "DU/1985/60"⟩, ⟨552, "DU/1997/741"⟩, ⟨560, "DU/2017/1529"⟩, ⟨568, "DU/2024/1221"⟩, ⟨581, "DU/1994/414"⟩, ⟨582, "DU/1989/163"⟩, ⟨583, "DU/1985/60"⟩, ⟨584, "DU/1985/60"⟩, ⟨602, "DU/2024/1221"⟩, ⟨603, "DU/2024/1221"⟩, ⟨604, "DU/2019/2019"⟩, ⟨606, "DU/2024/1221"⟩, ⟨615, "DU/1994/414"⟩, ⟨625, "DU/2005/565"⟩, ⟨631, "DU/2005/565"⟩, ⟨636, "DU/1994/414"⟩, ⟨637, "DU/1960/168"⟩, ⟨647, "DU/1964/93"⟩, ⟨670, "DU/1964/93"⟩, ⟨677, "DU/1997/741"⟩, ⟨680, "DU/2003/717"⟩, ⟨681, "DU/2003/717"⟩, ⟨685, "DU/2003/717"⟩, ⟨686, "DU/1997/741"⟩, ⟨687, "DU/2003/717"⟩, ⟨693, "DU/1960/168"⟩, ⟨706, "DU/1997/741"⟩, ⟨708, "DU/2008/1227"⟩, ⟨720, "DU/2003/1568"⟩, ⟨721, "DU/2003/789"⟩, ⟨722, "DU/2003/717"⟩, ⟨737, "DU/1997/741"⟩, ⟨740, "DU/1997/741"⟩, ⟨759, "DU/1997/741"⟩, ⟨765, "DU/2003/717"⟩, ⟨768, "DU/2017/1566"⟩, ⟨770, "DU/2017/1566"⟩, ⟨771, "DU/1995/78"⟩, ⟨775, "DU/1997/741"⟩, ⟨780, "DU/2008/1227"⟩, ⟨784, "DU/1964/296"⟩, ⟨787, "DU/1960/168"⟩, ⟨788, "DU/1960/168"⟩, ⟨791, "DU/1994/414"⟩, ⟨796, "DU/2003/721"⟩, ⟨797, "DU/2003/789"⟩, ⟨798, "DU/2007/1219"⟩, ⟨799, "DU/2009/700"⟩, ⟨800, "DU/2009/340"⟩, ⟨801, "DU/1997/741"⟩, ⟨804, "DU/1994/414"⟩, ⟨805, "DU/1994/414"⟩, ⟨811, "DU/1997/741"⟩, ⟨814, "DU/2004/880"⟩, ⟨819, "DU/1991/444"⟩, ⟨845, "DU/2001/627"⟩, ⟨846, "DU/2008/1227"⟩, ⟨849, "DU/1994/627"⟩, ⟨853, "DU/1994/414"⟩, ⟨854, "DU/1994/414"⟩, ⟨861, "DU/2026/203"⟩, ⟨866, "DU/2025/1019"⟩, ⟨870, "DU/1985/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_675

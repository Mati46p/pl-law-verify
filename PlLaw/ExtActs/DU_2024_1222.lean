import PlLaw.Ext

/-! DU/2024/1222: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1222
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/556" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1775" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1221"⟩, ⟨6, "DU/1964/296"⟩, ⟨8, "DU/2024/1221"⟩, ⟨10, "DU/1966/151"⟩, ⟨13, "DU/2023/1130"⟩, ⟨13, "DU/1997/348"⟩, ⟨13, "DU/2024/1221"⟩, ⟨15, "DU/1997/348"⟩, ⟨15, "DU/2024/1221"⟩, ⟨17, "DU/1974/141"⟩, ⟨18, "DU/1982/147"⟩, ⟨19, "DU/1985/60"⟩, ⟨20, "DU/2024/1221"⟩, ⟨36, "DU/1990/179"⟩, ⟨42, "DU/1990/462"⟩, ⟨47, "DU/1991/351"⟩, ⟨48, "DU/1992/86"⟩, ⟨49, "DU/1993/34"⟩, ⟨50, "DU/2024/1221"⟩, ⟨61, "DU/1994/83"⟩, ⟨61, "DU/2024/1221"⟩, ⟨62, "DU/1994/414"⟩, ⟨64, "DU/2024/1221"⟩, ⟨65, "DU/1995/439"⟩, ⟨65, "DU/2024/1221"⟩, ⟨66, "DU/1996/56"⟩, ⟨67, "DU/1996/491"⟩, ⟨72, "DU/1997/555"⟩, ⟨73, "DU/2024/1221"⟩, ⟨75, "DU/1997/741"⟩, ⟨76, "DU/1997/943"⟩, ⟨77, "DU/2001/25"⟩, ⟨78, "DU/2001/627"⟩, ⟨78, "DU/2024/1221"⟩, ⟨79, "DU/2001/1353"⟩, ⟨86, "DU/2002/676"⟩, ⟨92, "DU/2002/1112"⟩, ⟨93, "DU/2024/1221"⟩, ⟨95, "DU/2002/1068"⟩, ⟨95, "DU/2024/1221"⟩, ⟨96, "DU/2002/1204"⟩, ⟨98, "DU/2024/1221"⟩, ⟨105, "DU/2002/1661"⟩, ⟨106, "DU/2003/535"⟩, ⟨106, "DU/2024/1221"⟩, ⟨107, "DU/2004/2135"⟩, ⟨108, "DU/2005/565"⟩, ⟨110, "DU/2024/1221"⟩, ⟨112, "DU/2005/1537"⟩, ⟨113, "DU/2024/1221"⟩, ⟨115, "DU/2006/708"⟩, ⟨120, "DU/2006/709"⟩, ⟨125, "DU/2006/1410"⟩, ⟨126, "DU/2006/1635"⟩, ⟨131, "DU/2007/556"⟩, ⟨133, "DU/2024/1221"⟩, ⟨138, "DU/2007/590"⟩, ⟨139, "DU/2024/1221"⟩, ⟨141, "DU/2010/523"⟩, ⟨146, "DU/2010/675"⟩, ⟨163, "DU/2024/1221"⟩, ⟨262, "DU/2010/1228"⟩, ⟨262, "DU/2024/1221"⟩, ⟨263, "DU/2011/903"⟩, ⟨265, "DU/2024/1221"⟩, ⟨272, "DU/2011/1175"⟩, ⟨275, "DU/2012/1529"⟩, ⟨278, "DU/2013/1635"⟩, ⟨281, "DU/2024/1221"⟩, ⟨284, "DU/2024/1221"⟩, ⟨288, "DU/2013/1650"⟩, ⟨289, "DU/2024/1221"⟩, ⟨291, "DU/2014/827"⟩, ⟨292, "DU/2024/1221"⟩, ⟨297, "DU/2015/222"⟩, ⟨297, "DU/2024/1221"⟩, ⟨298, "DU/2015/978"⟩, ⟨298, "DU/2024/1221"⟩, ⟨299, "DU/2016/1579"⟩, ⟨305, "DU/2016/1947"⟩, ⟨310, "DU/2017/32"⟩, ⟨311, "DU/2024/1221"⟩, ⟨313, "DU/2017/2184"⟩, ⟨314, "DU/2010/675"⟩, ⟨316, "DU/2018/138"⟩, ⟨321, "DU/2018/723"⟩, ⟨322, "DU/2018/646"⟩, ⟨325, "DU/2018/649"⟩, ⟨326, "DU/2018/1137"⟩, ⟨326, "DU/2024/1221"⟩, ⟨327, "DU/2018/1560"⟩, ⟨328, "DU/2024/1221"⟩, ⟨331, "DU/2019/1728"⟩, ⟨332, "DU/2024/1221"⟩, ⟨333, "DU/2024/1221"⟩, ⟨334, "DU/2019/1775"⟩, ⟨336, "DU/2024/1221"⟩, ⟨340, "DU/2024/1221"⟩, ⟨341, "DU/2020/374"⟩, ⟨343, "DU/2024/1221"⟩, ⟨346, "DU/2024/1221"⟩, ⟨347, "DU/2020/695"⟩, ⟨348, "DU/2024/1221"⟩, ⟨350, "DU/2021/2333"⟩, ⟨351, "DU/2022/655"⟩, ⟨355, "DU/2022/583"⟩, ⟨355, "DU/2024/1221"⟩, ⟨356, "DU/2022/974"⟩, ⟨356, "DU/2024/1221"⟩, ⟨357, "DU/2023/1703"⟩, ⟨427, "DU/2014/827"⟩, ⟨566, "DU/1974/141"⟩, ⟨577, "DU/1998/1118"⟩, ⟨581, "DU/1998/1118"⟩, ⟨603, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2004/1800"⟩, ⟨13, "DU/2003/1966"⟩, ⟨20, "DU/2004/1800"⟩, ⟨21, "DU/2004/1800"⟩, ⟨22, "DU/2004/1800"⟩, ⟨23, "DU/2004/1800"⟩, ⟨24, "DU/2004/1800"⟩, ⟨27, "DU/2004/1800"⟩, ⟨50, "DU/2004/1800"⟩, ⟨54, "DU/2004/1800"⟩, ⟨56, "DU/2004/1800"⟩, ⟨58, "DU/2004/1800"⟩, ⟨59, "DU/2004/1800"⟩, ⟨60, "DU/2004/1800"⟩, ⟨61, "DU/2004/1800"⟩, ⟨64, "DU/2004/1800"⟩, ⟨65, "DU/2004/1800"⟩, ⟨73, "DU/2004/1800"⟩, ⟨74, "DU/2004/1800"⟩, ⟨78, "DU/2004/1800"⟩, ⟨93, "DU/2004/1800"⟩, ⟨94, "DU/2004/1800"⟩, ⟨95, "DU/2004/1800"⟩, ⟨98, "DU/2004/1800"⟩, ⟨99, "DU/2004/1800"⟩, ⟨102, "DU/2004/1800"⟩, ⟨106, "DU/2004/1800"⟩, ⟨110, "DU/2004/1800"⟩, ⟨113, "DU/2004/1800"⟩, ⟨133, "DU/2004/1800"⟩, ⟨137, "DU/2004/1800"⟩, ⟨139, "DU/2004/1800"⟩, ⟨156, "DU/2004/1800"⟩, ⟨213, "DU/2004/1800"⟩, ⟨219, "DU/2004/1800"⟩, ⟨262, "DU/2004/1800"⟩, ⟨265, "DU/2004/1800"⟩, ⟨266, "DU/2004/1800"⟩, ⟨267, "DU/2004/1800"⟩, ⟨268, "DU/2004/1800"⟩, ⟨269, "DU/2004/1800"⟩, ⟨270, "DU/2004/1800"⟩, ⟨271, "DU/2004/1800"⟩, ⟨281, "DU/2004/1800"⟩, ⟨284, "DU/2004/1800"⟩, ⟨285, "DU/2004/1800"⟩, ⟨286, "DU/2004/1800"⟩, ⟨289, "DU/2004/1800"⟩, ⟨290, "DU/2004/1800"⟩, ⟨292, "DU/2004/1800"⟩, ⟨297, "DU/2004/1800"⟩, ⟨298, "DU/2004/1800"⟩, ⟨311, "DU/2004/1800"⟩, ⟨326, "DU/2004/1800"⟩, ⟨328, "DU/2004/1800"⟩, ⟨329, "DU/2004/1800"⟩, ⟨332, "DU/2004/1800"⟩, ⟨333, "DU/2004/1800"⟩, ⟨336, "DU/2004/1800"⟩, ⟨340, "DU/2004/1800"⟩, ⟨343, "DU/2004/1800"⟩, ⟨344, "DU/2004/1800"⟩, ⟨345, "DU/2004/1800"⟩, ⟨346, "DU/2004/1800"⟩, ⟨348, "DU/2004/1800"⟩, ⟨355, "DU/2004/1800"⟩, ⟨356, "DU/2004/1800"⟩, ⟨365, "DU/2004/1800"⟩, ⟨366, "DU/2004/1800"⟩, ⟨373, "DU/2004/1800"⟩, ⟨381, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1222

import PlLaw.Ext

/-! DU/2010/1427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/768" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2025/1006" => .obowiazujacy
  | "DU/2025/1191" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | "DU/2025/1794" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2011/1092"⟩, ⟨74, "DU/2022/583"⟩, ⟨77, "DU/2003/1176"⟩, ⟨77, "DU/2022/583"⟩, ⟨94, "DU/2011/112"⟩, ⟨96, "DU/2011/112"⟩, ⟨111, "DU/2011/112"⟩, ⟨115, "DU/2002/676"⟩, ⟨141, "DU/2011/112"⟩, ⟨146, "DU/2014/1741"⟩, ⟨167, "DU/2014/1741"⟩, ⟨215, "DU/2005/565"⟩, ⟨216, "DU/2005/565"⟩, ⟨222, "DU/2012/1529"⟩, ⟨225, "DU/2012/1529"⟩, ⟨227, "DU/1997/939"⟩, ⟨235, "DU/2010/1131"⟩, ⟨238, "DU/2010/1131"⟩, ⟨250, "DU/2010/1131"⟩, ⟨250, "DU/2022/583"⟩, ⟨252, "DU/2010/1131"⟩, ⟨259, "DU/2005/565"⟩, ⟨260, "DU/2005/565"⟩, ⟨267, "DU/2005/565"⟩, ⟨268, "DU/2005/565"⟩, ⟨272, "DU/2005/565"⟩, ⟨276, "DU/2005/565"⟩, ⟨277, "DU/2005/565"⟩, ⟨278, "DU/2005/565"⟩, ⟨286, "DU/1997/939"⟩, ⟨290, "DU/2011/715"⟩, ⟨291, "DU/2011/1175"⟩, ⟨292, "DU/2010/530"⟩, ⟨314, "DU/1960/168"⟩, ⟨314, "DU/2005/565"⟩, ⟨336, "DU/2020/2320"⟩, ⟨342, "DU/2005/565"⟩, ⟨347, "DU/1982/147"⟩, ⟨364, "DU/2020/2320"⟩, ⟨379, "DU/2020/2320"⟩, ⟨399, "DU/2014/1741"⟩, ⟨404, "DU/2020/2320"⟩, ⟨417, "DU/2020/2320"⟩, ⟨427, "DU/2020/2320"⟩, ⟨437, "DU/2020/2320"⟩, ⟨438, "DU/2005/565"⟩, ⟨454, "DU/2020/2320"⟩, ⟨466, "DU/2020/2320"⟩, ⟨491, "DU/2006/1043"⟩, ⟨499, "DU/2013/1650"⟩, ⟨503, "DU/2003/1176"⟩, ⟨504, "DU/2003/1176"⟩, ⟨506, "DU/2003/1176"⟩, ⟨531, "DU/2003/1176"⟩, ⟨532, "DU/2003/1176"⟩, ⟨533, "DU/2003/1176"⟩, ⟨541, "DU/2005/565"⟩, ⟨542, "DU/2005/565"⟩, ⟨543, "DU/2004/2702"⟩, ⟨544, "DU/2010/1131"⟩, ⟨550, "DU/2010/1131"⟩, ⟨554, "DU/2003/1176"⟩, ⟨555, "DU/2003/1176"⟩, ⟨558, "DU/2010/1131"⟩, ⟨568, "DU/2003/1176"⟩, ⟨571, "DU/2003/1176"⟩, ⟨573, "DU/2003/1176"⟩, ⟨574, "DU/2003/1176"⟩, ⟨575, "DU/2003/1176"⟩, ⟨594, "DU/2003/1176"⟩, ⟨634, "DU/2003/2255"⟩, ⟨640, "DU/2010/1131"⟩, ⟨643, "DU/2010/1131"⟩, ⟨645, "DU/2005/565"⟩, ⟨653, "DU/2005/565"⟩, ⟨662, "DU/2005/565"⟩, ⟨682, "DU/2016/1579"⟩, ⟨683, "DU/2016/1579"⟩, ⟨685, "DU/2021/1641"⟩, ⟨724, "DU/1997/939"⟩, ⟨724, "DU/2005/1538"⟩, ⟨724, "DU/2004/1546"⟩, ⟨725, "DU/1997/939"⟩, ⟨767, "DU/2001/1148"⟩, ⟨793, "DU/2026/203"⟩, ⟨796, "DU/2025/1794"⟩, ⟨798, "DU/2024/854"⟩, ⟨801, "DU/2022/583"⟩, ⟨808, "DU/2023/1234"⟩, ⟨813, "DU/2025/1006"⟩, ⟨821, "DU/2025/1216"⟩, ⟨823, "DU/2025/1191"⟩, ⟨837, "DU/2011/768"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨778, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1427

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
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2011/1092"⟩, ⟨79, "DU/2022/583"⟩, ⟨84, "DU/2003/1176"⟩, ⟨85, "DU/2022/583"⟩, ⟨106, "DU/2011/112"⟩, ⟨109, "DU/2011/112"⟩, ⟨125, "DU/2011/112"⟩, ⟨129, "DU/2002/676"⟩, ⟨155, "DU/2011/112"⟩, ⟨160, "DU/2014/1741"⟩, ⟨181, "DU/2014/1741"⟩, ⟨229, "DU/2005/565"⟩, ⟨230, "DU/2005/565"⟩, ⟨236, "DU/2012/1529"⟩, ⟨239, "DU/2012/1529"⟩, ⟨241, "DU/1997/939"⟩, ⟨249, "DU/2010/1131"⟩, ⟨252, "DU/2010/1131"⟩, ⟨264, "DU/2010/1131"⟩, ⟨264, "DU/2022/583"⟩, ⟨267, "DU/2010/1131"⟩, ⟨274, "DU/2005/565"⟩, ⟨275, "DU/2005/565"⟩, ⟨285, "DU/2005/565"⟩, ⟨286, "DU/2005/565"⟩, ⟨290, "DU/2005/565"⟩, ⟨294, "DU/2005/565"⟩, ⟨295, "DU/2005/565"⟩, ⟨296, "DU/2005/565"⟩, ⟨304, "DU/1997/939"⟩, ⟨308, "DU/2011/715"⟩, ⟨309, "DU/2011/1175"⟩, ⟨310, "DU/2010/530"⟩, ⟨332, "DU/1960/168"⟩, ⟨332, "DU/2005/565"⟩, ⟨354, "DU/2020/2320"⟩, ⟨361, "DU/2005/565"⟩, ⟨366, "DU/1982/147"⟩, ⟨383, "DU/2020/2320"⟩, ⟨398, "DU/2020/2320"⟩, ⟨418, "DU/2014/1741"⟩, ⟨423, "DU/2020/2320"⟩, ⟨425, "DU/2005/565"⟩, ⟨436, "DU/2020/2320"⟩, ⟨446, "DU/2020/2320"⟩, ⟨456, "DU/2020/2320"⟩, ⟨457, "DU/2005/565"⟩, ⟨473, "DU/2020/2320"⟩, ⟨485, "DU/2020/2320"⟩, ⟨509, "DU/2006/1043"⟩, ⟨519, "DU/2013/1650"⟩, ⟨525, "DU/2003/1176"⟩, ⟨526, "DU/2003/1176"⟩, ⟨528, "DU/2003/1176"⟩, ⟨553, "DU/2003/1176"⟩, ⟨554, "DU/2003/1176"⟩, ⟨555, "DU/2003/1176"⟩, ⟨563, "DU/2005/565"⟩, ⟨564, "DU/2005/565"⟩, ⟨565, "DU/2004/2702"⟩, ⟨566, "DU/2010/1131"⟩, ⟨572, "DU/2010/1131"⟩, ⟨576, "DU/2003/1176"⟩, ⟨577, "DU/2003/1176"⟩, ⟨580, "DU/2010/1131"⟩, ⟨590, "DU/2003/1176"⟩, ⟨593, "DU/2003/1176"⟩, ⟨595, "DU/2003/1176"⟩, ⟨596, "DU/2003/1176"⟩, ⟨597, "DU/2003/1176"⟩, ⟨616, "DU/2003/1176"⟩, ⟨656, "DU/2003/2255"⟩, ⟨662, "DU/2010/1131"⟩, ⟨665, "DU/2010/1131"⟩, ⟨667, "DU/2005/565"⟩, ⟨675, "DU/2005/565"⟩, ⟨684, "DU/2005/565"⟩, ⟨704, "DU/2016/1579"⟩, ⟨705, "DU/2016/1579"⟩, ⟨707, "DU/2021/1641"⟩, ⟨747, "DU/1997/939"⟩, ⟨747, "DU/2005/1538"⟩, ⟨747, "DU/2004/1546"⟩, ⟨748, "DU/1997/939"⟩, ⟨791, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨802, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1427

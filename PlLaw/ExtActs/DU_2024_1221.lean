import PlLaw.Ext

/-! DU/2024/1221: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1221
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1537" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/556" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2007/556"⟩, ⟨37, "DU/2010/675"⟩, ⟨51, "DU/1993/34"⟩, ⟨52, "DU/2023/1703"⟩, ⟨80, "DU/1994/591"⟩, ⟨86, "DU/1997/602"⟩, ⟨102, "DU/2007/590"⟩, ⟨106, "DU/2007/556"⟩, ⟨114, "DU/2014/827"⟩, ⟨164, "DU/2010/675"⟩, ⟨167, "DU/1971/114"⟩, ⟨214, "DU/2010/675"⟩, ⟨256, "DU/2005/565"⟩, ⟨278, "DU/2005/565"⟩, ⟨285, "DU/2005/565"⟩, ⟨290, "DU/2010/675"⟩, ⟨309, "DU/1998/1118"⟩, ⟨332, "DU/1998/1118"⟩, ⟨413, "DU/1998/1118"⟩, ⟨442, "DU/2010/675"⟩, ⟨443, "DU/2010/675"⟩, ⟨451, "DU/1997/926"⟩, ⟨468, "DU/2010/675"⟩, ⟨482, "DU/1960/168"⟩, ⟨521, "DU/1994/591"⟩, ⟨545, "DU/2018/1560"⟩, ⟨546, "DU/2007/590"⟩, ⟨551, "DU/2016/904"⟩, ⟨554, "DU/2007/590"⟩, ⟨558, "DU/2002/1955"⟩, ⟨571, "DU/2002/1955"⟩, ⟨572, "DU/1964/93"⟩, ⟨595, "DU/2018/646"⟩, ⟨611, "DU/1997/555"⟩, ⟨661, "DU/2005/565"⟩, ⟨770, "DU/2007/331"⟩, ⟨770, "DU/2018/646"⟩, ⟨771, "DU/2018/646"⟩, ⟨773, "DU/2007/331"⟩, ⟨774, "DU/2007/331"⟩, ⟨833, "DU/2000/948"⟩, ⟨855, "DU/1993/34"⟩, ⟨955, "DU/2018/1560"⟩, ⟨1007, "DU/1993/34"⟩, ⟨1095, "DU/2007/331"⟩, ⟨1141, "DU/1960/168"⟩, ⟨1189, "DU/1993/34"⟩, ⟨1396, "DU/1989/104"⟩, ⟨1489, "DU/1960/168"⟩, ⟨1555, "DU/2002/1112"⟩, ⟨1693, "DU/2010/675"⟩, ⟨1694, "DU/2010/675"⟩, ⟨1722, "DU/2010/675"⟩, ⟨1771, "DU/2010/675"⟩, ⟨1778, "DU/2010/675"⟩, ⟨1796, "DU/1960/168"⟩, ⟨1838, "DU/2010/675"⟩, ⟨1839, "DU/2010/675"⟩, ⟨1843, "DU/2010/675"⟩, ⟨1844, "DU/2010/675"⟩, ⟨1845, "DU/1960/168"⟩, ⟨1849, "DU/1960/168"⟩, ⟨1882, "DU/2010/675"⟩, ⟨2049, "DU/2000/1037"⟩, ⟨2060, "DU/2000/1037"⟩, ⟨2093, "DU/1960/168"⟩, ⟨2220, "DU/1994/591"⟩, ⟨2222, "DU/1994/591"⟩, ⟨2280, "DU/2016/542"⟩, ⟨2281, "DU/2006/1700"⟩, ⟨2311, "DU/2002/1112"⟩, ⟨2373, "DU/2016/542"⟩, ⟨2379, "DU/2018/646"⟩, ⟨2385, "DU/2014/827"⟩, ⟨2430, "DU/2014/827"⟩, ⟨2431, "DU/2014/827"⟩, ⟨2486, "DU/2003/873"⟩, ⟨2547, "DU/2010/1131"⟩, ⟨2550, "DU/2005/565"⟩, ⟨2551, "DU/2023/1234"⟩, ⟨2557, "DU/2010/1427"⟩, ⟨2558, "DU/2010/1427"⟩, ⟨2559, "DU/2010/1427"⟩, ⟨2562, "DU/2010/1427"⟩, ⟨2568, "DU/2010/530"⟩, ⟨2654, "DU/2003/873"⟩, ⟨2667, "DU/2003/873"⟩, ⟨2673, "DU/2003/873"⟩, ⟨2719, "DU/2005/565"⟩, ⟨2847, "DU/2004/2135"⟩, ⟨2849, "DU/1997/926"⟩, ⟨2961, "DU/2003/873"⟩, ⟨2968, "DU/2005/565"⟩, ⟨2978, "DU/2023/1703"⟩, ⟨3110, "DU/1998/1118"⟩, ⟨3122, "DU/1960/168"⟩, ⟨3123, "DU/1960/168"⟩, ⟨3125, "DU/1960/168"⟩, ⟨3150, "DU/1964/93"⟩, ⟨3209, "DU/2016/1823"⟩, ⟨3210, "DU/2016/1823"⟩, ⟨3213, "DU/2016/1823"⟩, ⟨3229, "DU/2016/1823"⟩, ⟨3262, "DU/2007/590"⟩, ⟨3323, "DU/2002/1204"⟩, ⟨3324, "DU/2002/1204"⟩, ⟨3326, "DU/1993/211"⟩, ⟨3358, "DU/2018/1000"⟩, ⟨3359, "DU/2018/1000"⟩, ⟨3393, "DU/2001/508"⟩, ⟨3437, "DU/2010/675"⟩, ⟨3481, "DU/1974/141"⟩, ⟨3523, "DU/1964/93"⟩, ⟨3560, "DU/2006/1658"⟩, ⟨3574, "DU/2002/1360"⟩, ⟨3583, "DU/2012/1203"⟩, ⟨3610, "DU/1964/93"⟩, ⟨3615, "DU/2018/646"⟩, ⟨3631, "DU/2001/25"⟩, ⟨3632, "DU/2012/1203"⟩, ⟨3633, "DU/2007/556"⟩, ⟨3635, "DU/2018/646"⟩, ⟨3636, "DU/2018/646"⟩, ⟨3637, "DU/1960/168"⟩, ⟨3686, "DU/2006/1537"⟩, ⟨3689, "DU/2007/556"⟩, ⟨3701, "DU/2007/556"⟩, ⟨3705, "DU/2007/556"⟩, ⟨3711, "DU/1960/168"⟩, ⟨3738, "DU/2010/675"⟩, ⟨3748, "DU/1964/296"⟩, ⟨3749, "DU/1960/168"⟩, ⟨3754, "DU/2010/675"⟩, ⟨3849, "DU/2010/675"⟩, ⟨3850, "DU/2010/675"⟩, ⟨3851, "DU/2007/590"⟩, ⟨3856, "DU/2010/675"⟩, ⟨3864, "DU/2010/675"⟩, ⟨3865, "DU/2010/675"⟩, ⟨3866, "DU/2010/675"⟩, ⟨3867, "DU/2010/675"⟩, ⟨3892, "DU/1960/168"⟩, ⟨3897, "DU/1997/557"⟩, ⟨3898, "DU/2001/1148"⟩, ⟨3902, "DU/2001/1148"⟩, ⟨3906, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1221

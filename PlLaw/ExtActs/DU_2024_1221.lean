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
def okRefs : List ExtRef := [⟨42, "DU/2007/556"⟩, ⟨56, "DU/2010/675"⟩, ⟨70, "DU/1993/34"⟩, ⟨71, "DU/2023/1703"⟩, ⟨99, "DU/1994/591"⟩, ⟨105, "DU/1997/602"⟩, ⟨121, "DU/2007/590"⟩, ⟨125, "DU/2007/556"⟩, ⟨133, "DU/2014/827"⟩, ⟨184, "DU/2010/675"⟩, ⟨187, "DU/1971/114"⟩, ⟨234, "DU/2010/675"⟩, ⟨276, "DU/2005/565"⟩, ⟨298, "DU/2005/565"⟩, ⟨305, "DU/2005/565"⟩, ⟨310, "DU/2010/675"⟩, ⟨329, "DU/1998/1118"⟩, ⟨352, "DU/1998/1118"⟩, ⟨434, "DU/1998/1118"⟩, ⟨463, "DU/2010/675"⟩, ⟨464, "DU/2010/675"⟩, ⟨472, "DU/1997/926"⟩, ⟨489, "DU/2010/675"⟩, ⟨504, "DU/1960/168"⟩, ⟨544, "DU/1994/591"⟩, ⟨569, "DU/2018/1560"⟩, ⟨570, "DU/2007/590"⟩, ⟨577, "DU/2016/904"⟩, ⟨580, "DU/2007/590"⟩, ⟨584, "DU/2002/1955"⟩, ⟨598, "DU/1964/93"⟩, ⟨624, "DU/2018/646"⟩, ⟨641, "DU/1997/555"⟩, ⟨694, "DU/2005/565"⟩, ⟨805, "DU/2007/331"⟩, ⟨805, "DU/2018/646"⟩, ⟨806, "DU/2018/646"⟩, ⟨808, "DU/2007/331"⟩, ⟨809, "DU/2007/331"⟩, ⟨868, "DU/2000/948"⟩, ⟨890, "DU/1993/34"⟩, ⟨991, "DU/2018/1560"⟩, ⟨1043, "DU/1993/34"⟩, ⟨1132, "DU/2007/331"⟩, ⟨1178, "DU/1960/168"⟩, ⟨1225, "DU/1993/34"⟩, ⟨1435, "DU/1989/104"⟩, ⟨1530, "DU/1960/168"⟩, ⟨1597, "DU/2002/1112"⟩, ⟨1738, "DU/2010/675"⟩, ⟨1739, "DU/2010/675"⟩, ⟨1768, "DU/2010/675"⟩, ⟨1818, "DU/2010/675"⟩, ⟨1825, "DU/2010/675"⟩, ⟨1843, "DU/1960/168"⟩, ⟨1886, "DU/2010/675"⟩, ⟨1887, "DU/2010/675"⟩, ⟨1892, "DU/2010/675"⟩, ⟨1893, "DU/2010/675"⟩, ⟨1895, "DU/1960/168"⟩, ⟨1899, "DU/1960/168"⟩, ⟨1932, "DU/2010/675"⟩, ⟨2102, "DU/2000/1037"⟩, ⟨2113, "DU/2000/1037"⟩, ⟨2148, "DU/1960/168"⟩, ⟨2279, "DU/1994/591"⟩, ⟨2282, "DU/1994/591"⟩, ⟨2340, "DU/2016/542"⟩, ⟨2341, "DU/2006/1700"⟩, ⟨2371, "DU/2002/1112"⟩, ⟨2434, "DU/2016/542"⟩, ⟨2440, "DU/2018/646"⟩, ⟨2446, "DU/2014/827"⟩, ⟨2491, "DU/2014/827"⟩, ⟨2492, "DU/2014/827"⟩, ⟨2549, "DU/2003/873"⟩, ⟨2611, "DU/2010/1131"⟩, ⟨2614, "DU/2005/565"⟩, ⟨2615, "DU/2023/1234"⟩, ⟨2621, "DU/2010/1427"⟩, ⟨2622, "DU/2010/1427"⟩, ⟨2623, "DU/2010/1427"⟩, ⟨2626, "DU/2010/1427"⟩, ⟨2632, "DU/2010/530"⟩, ⟨2718, "DU/2003/873"⟩, ⟨2733, "DU/2003/873"⟩, ⟨2739, "DU/2003/873"⟩, ⟨2786, "DU/2005/565"⟩, ⟨2914, "DU/2004/2135"⟩, ⟨2916, "DU/1997/926"⟩, ⟨3038, "DU/2005/565"⟩, ⟨3048, "DU/2023/1703"⟩, ⟨3183, "DU/1998/1118"⟩, ⟨3195, "DU/1960/168"⟩, ⟨3196, "DU/1960/168"⟩, ⟨3198, "DU/1960/168"⟩, ⟨3224, "DU/1964/93"⟩, ⟨3285, "DU/2016/1823"⟩, ⟨3286, "DU/2016/1823"⟩, ⟨3289, "DU/2016/1823"⟩, ⟨3306, "DU/2016/1823"⟩, ⟨3339, "DU/2007/590"⟩, ⟨3401, "DU/2002/1204"⟩, ⟨3402, "DU/2002/1204"⟩, ⟨3404, "DU/1993/211"⟩, ⟨3436, "DU/2018/1000"⟩, ⟨3437, "DU/2018/1000"⟩, ⟨3473, "DU/2001/508"⟩, ⟨3516, "DU/2010/675"⟩, ⟨3560, "DU/1974/141"⟩, ⟨3602, "DU/1964/93"⟩, ⟨3638, "DU/2006/1658"⟩, ⟨3652, "DU/2002/1360"⟩, ⟨3661, "DU/2012/1203"⟩, ⟨3688, "DU/1964/93"⟩, ⟨3693, "DU/2018/646"⟩, ⟨3709, "DU/2001/25"⟩, ⟨3710, "DU/2012/1203"⟩, ⟨3711, "DU/2007/556"⟩, ⟨3713, "DU/2018/646"⟩, ⟨3714, "DU/2018/646"⟩, ⟨3715, "DU/1960/168"⟩, ⟨3765, "DU/2006/1537"⟩, ⟨3768, "DU/2007/556"⟩, ⟨3780, "DU/2007/556"⟩, ⟨3784, "DU/2007/556"⟩, ⟨3790, "DU/1960/168"⟩, ⟨3817, "DU/2010/675"⟩, ⟨3827, "DU/1964/296"⟩, ⟨3828, "DU/1960/168"⟩, ⟨3833, "DU/2010/675"⟩, ⟨3928, "DU/2010/675"⟩, ⟨3929, "DU/2010/675"⟩, ⟨3930, "DU/2007/590"⟩, ⟨3936, "DU/2010/675"⟩, ⟨3944, "DU/2010/675"⟩, ⟨3945, "DU/2010/675"⟩, ⟨3946, "DU/2010/675"⟩, ⟨3947, "DU/2010/675"⟩, ⟨3978, "DU/1997/557"⟩, ⟨3979, "DU/2001/1148"⟩, ⟨3983, "DU/2001/1148"⟩, ⟨3987, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1221

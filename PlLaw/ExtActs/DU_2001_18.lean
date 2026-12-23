import PlLaw.Ext

/-! DU/2001/18: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_18
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨33, "DU/2011/654"⟩, ⟨87, "DU/2001/1381"⟩, ⟨106, "DU/2017/599"⟩, ⟨121, "DU/2011/789"⟩, ⟨184, "DU/2018/649"⟩, ⟨247, "DU/2011/981"⟩, ⟨312, "DU/1974/141"⟩, ⟨364, "DU/1974/141"⟩, ⟨369, "DU/1998/1118"⟩, ⟨502, "DU/1974/141"⟩, ⟨544, "DU/1974/141"⟩, ⟨547, "DU/1998/1118"⟩, ⟨566, "DU/1974/141"⟩, ⟨567, "DU/1994/535"⟩, ⟨583, "DU/1974/141"⟩, ⟨812, "DU/2018/1668"⟩, ⟨823, "DU/2009/1240"⟩, ⟨916, "DU/2017/599"⟩, ⟨923, "DU/2017/599"⟩, ⟨991, "DU/2016/542"⟩, ⟨1080, "DU/1985/49"⟩, ⟨1302, "DU/2009/417"⟩, ⟨1335, "DU/1997/152"⟩, ⟨1335, "DU/2001/1381"⟩, ⟨1402, "DU/2016/542"⟩, ⟨1440, "DU/1997/555"⟩, ⟨1522, "DU/2003/717"⟩, ⟨1540, "DU/2000/1321"⟩, ⟨1560, "DU/2001/627"⟩, ⟨1572, "DU/2001/627"⟩, ⟨1603, "DU/2011/789"⟩, ⟨1613, "DU/2011/789"⟩, ⟨1614, "DU/2011/789"⟩, ⟨1636, "DU/2000/1321"⟩, ⟨1668, "DU/2000/1321"⟩, ⟨1669, "DU/2000/1321"⟩, ⟨1670, "DU/2000/1321"⟩, ⟨1672, "DU/2000/1321"⟩, ⟨1677, "DU/2000/1321"⟩, ⟨1679, "DU/2000/1321"⟩, ⟨1682, "DU/2000/1321"⟩, ⟨1715, "DU/1960/168"⟩, ⟨1754, "DU/1960/168"⟩, ⟨1765, "DU/1960/168"⟩, ⟨1803, "DU/2008/1227"⟩, ⟨1808, "DU/2008/1227"⟩, ⟨1810, "DU/1994/414"⟩, ⟨1810, "DU/1960/168"⟩, ⟨1812, "DU/1994/414"⟩, ⟨1815, "DU/2011/789"⟩, ⟨1815, "DU/1960/168"⟩, ⟨1857, "DU/2006/1658"⟩, ⟨2006, "DU/2007/590"⟩, ⟨2047, "DU/1997/740"⟩, ⟨2175, "DU/2011/789"⟩, ⟨2263, "DU/1991/131"⟩, ⟨2306, "DU/2003/717"⟩, ⟨2338, "DU/2011/981"⟩, ⟨2339, "DU/1994/414"⟩, ⟨2386, "DU/1960/168"⟩, ⟨2397, "DU/1960/168"⟩, ⟨2419, "DU/2008/1227"⟩, ⟨2420, "DU/1994/414"⟩, ⟨2421, "DU/1997/741"⟩, ⟨2437, "DU/1991/31"⟩, ⟨2678, "DU/1974/141"⟩, ⟨2691, "DU/1974/141"⟩, ⟨2871, "DU/1960/168"⟩, ⟨2884, "DU/1974/141"⟩, ⟨3042, "DU/1983/173"⟩, ⟨3262, "DU/2007/590"⟩, ⟨3292, "DU/1984/24"⟩, ⟨3417, "DU/1964/93"⟩, ⟨3478, "DU/2003/1152"⟩, ⟨3488, "DU/1964/296"⟩, ⟨3492, "DU/1964/93"⟩, ⟨3516, "DU/2009/1240"⟩, ⟨3518, "DU/2006/1658"⟩, ⟨3565, "DU/1964/93"⟩, ⟨3602, "DU/1974/141"⟩, ⟨3647, "DU/1994/591"⟩, ⟨3648, "DU/1964/93"⟩, ⟨3654, "DU/2009/1240"⟩, ⟨3671, "DU/1994/414"⟩, ⟨3687, "DU/1994/591"⟩, ⟨3688, "DU/1994/591"⟩, ⟨3691, "DU/1989/10"⟩, ⟨3707, "DU/1996/561"⟩, ⟨3722, "DU/1998/1118"⟩, ⟨3723, "DU/1998/1118"⟩, ⟨3724, "DU/1998/1118"⟩, ⟨3725, "DU/1998/1118"⟩, ⟨3735, "DU/1998/1118"⟩, ⟨3752, "DU/1960/168"⟩, ⟨3764, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3780, "DU/1986/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_18

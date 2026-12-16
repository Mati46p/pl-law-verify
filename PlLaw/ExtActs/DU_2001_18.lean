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
  | "DU/2001/18" => .obowiazujacy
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
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/2011/654"⟩, ⟨88, "DU/2001/1381"⟩, ⟨107, "DU/2017/599"⟩, ⟨188, "DU/2018/649"⟩, ⟨252, "DU/2011/981"⟩, ⟨322, "DU/1974/141"⟩, ⟨374, "DU/1974/141"⟩, ⟨379, "DU/1998/1118"⟩, ⟨514, "DU/1974/141"⟩, ⟨556, "DU/1974/141"⟩, ⟨559, "DU/1998/1118"⟩, ⟨579, "DU/1974/141"⟩, ⟨580, "DU/1994/535"⟩, ⟨596, "DU/1974/141"⟩, ⟨831, "DU/2018/1668"⟩, ⟨842, "DU/2009/1240"⟩, ⟨935, "DU/2017/599"⟩, ⟨939, "DU/2017/599"⟩, ⟨1008, "DU/2016/542"⟩, ⟨1326, "DU/2009/417"⟩, ⟨1360, "DU/1997/152"⟩, ⟨1360, "DU/2001/1381"⟩, ⟨1428, "DU/2016/542"⟩, ⟨1466, "DU/1997/555"⟩, ⟨1549, "DU/2003/717"⟩, ⟨1567, "DU/2000/1321"⟩, ⟨1587, "DU/2001/627"⟩, ⟨1599, "DU/2001/627"⟩, ⟨1630, "DU/2000/1321"⟩, ⟨1662, "DU/2000/1321"⟩, ⟨1663, "DU/2000/1321"⟩, ⟨1664, "DU/2000/1321"⟩, ⟨1666, "DU/2000/1321"⟩, ⟨1671, "DU/2000/1321"⟩, ⟨1673, "DU/2000/1321"⟩, ⟨1676, "DU/2000/1321"⟩, ⟨1710, "DU/1960/168"⟩, ⟨1750, "DU/1960/168"⟩, ⟨1761, "DU/1960/168"⟩, ⟨1799, "DU/2008/1227"⟩, ⟨1804, "DU/2008/1227"⟩, ⟨1806, "DU/1994/414"⟩, ⟨1806, "DU/1960/168"⟩, ⟨1808, "DU/1994/414"⟩, ⟨1810, "DU/1994/414"⟩, ⟨1811, "DU/2011/789"⟩, ⟨1811, "DU/1960/168"⟩, ⟨1853, "DU/2006/1658"⟩, ⟨2001, "DU/2007/590"⟩, ⟨2042, "DU/1997/740"⟩, ⟨2172, "DU/2011/789"⟩, ⟨2260, "DU/1991/131"⟩, ⟨2303, "DU/2003/717"⟩, ⟨2335, "DU/2011/981"⟩, ⟨2336, "DU/1994/414"⟩, ⟨2383, "DU/1960/168"⟩, ⟨2394, "DU/1960/168"⟩, ⟨2416, "DU/2008/1227"⟩, ⟨2417, "DU/1994/414"⟩, ⟨2418, "DU/1997/741"⟩, ⟨2434, "DU/1991/31"⟩, ⟨2674, "DU/1974/141"⟩, ⟨2687, "DU/1974/141"⟩, ⟨2867, "DU/1960/168"⟩, ⟨2878, "DU/1974/141"⟩, ⟨3036, "DU/1983/173"⟩, ⟨3258, "DU/2007/590"⟩, ⟨3288, "DU/1984/24"⟩, ⟨3415, "DU/1964/93"⟩, ⟨3478, "DU/2003/1152"⟩, ⟨3488, "DU/1964/296"⟩, ⟨3492, "DU/1964/93"⟩, ⟨3516, "DU/2009/1240"⟩, ⟨3518, "DU/2006/1658"⟩, ⟨3565, "DU/1964/93"⟩, ⟨3601, "DU/1974/141"⟩, ⟨3646, "DU/1994/591"⟩, ⟨3647, "DU/1964/93"⟩, ⟨3653, "DU/2009/1240"⟩, ⟨3670, "DU/1994/414"⟩, ⟨3686, "DU/1994/591"⟩, ⟨3687, "DU/1994/591"⟩, ⟨3690, "DU/1989/10"⟩, ⟨3706, "DU/1996/561"⟩, ⟨3722, "DU/1998/1118"⟩, ⟨3723, "DU/1998/1118"⟩, ⟨3724, "DU/1998/1118"⟩, ⟨3725, "DU/1998/1118"⟩, ⟨3736, "DU/1998/1118"⟩, ⟨3753, "DU/1960/168"⟩, ⟨3766, "DU/1974/141"⟩, ⟨3782, "DU/2001/18"⟩, ⟨3814, "DU/2024/1897"⟩, ⟨3816, "DU/2024/1907"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3779, "DU/1986/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_18

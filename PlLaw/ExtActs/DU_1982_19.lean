import PlLaw.Ext

/-! DU/1982/19: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_19
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨3, "DU/2022/1700"⟩, ⟨14, "DU/2017/59"⟩, ⟨15, "DU/2017/59"⟩, ⟨22, "DU/1991/234"⟩, ⟨39, "DU/2018/1668"⟩, ⟨40, "DU/2017/59"⟩, ⟨77, "DU/1991/234"⟩, ⟨124, "DU/1960/168"⟩, ⟨253, "DU/1960/168"⟩, ⟨277, "DU/1991/234"⟩, ⟨500, "DU/2005/565"⟩, ⟨685, "DU/1960/168"⟩, ⟨732, "DU/1998/1118"⟩, ⟨736, "DU/1998/1118"⟩, ⟨748, "DU/1974/141"⟩, ⟨753, "DU/1974/141"⟩, ⟨756, "DU/1998/1118"⟩, ⟨762, "DU/2023/1234"⟩, ⟨770, "DU/2011/814"⟩, ⟨775, "DU/2011/814"⟩, ⟨961, "DU/1992/428"⟩, ⟨966, "DU/2008/1505"⟩, ⟨1002, "DU/2025/1661"⟩, ⟨1064, "DU/1997/776"⟩, ⟨1070, "DU/1974/141"⟩, ⟨1122, "DU/1997/1080"⟩, ⟨1173, "DU/1997/553"⟩, ⟨1226, "DU/1974/141"⟩, ⟨1234, "DU/1974/141"⟩, ⟨1257, "DU/1974/141"⟩, ⟨1267, "DU/2015/1240"⟩, ⟨1285, "DU/2017/59"⟩, ⟨1291, "DU/2006/1658"⟩, ⟨1296, "DU/1974/141"⟩, ⟨1301, "DU/2025/620"⟩, ⟨1330, "DU/1997/593"⟩, ⟨1330, "DU/1974/141"⟩, ⟨1343, "DU/2004/2135"⟩, ⟨1351, "DU/1974/141"⟩, ⟨1376, "DU/2009/206"⟩, ⟨1391, "DU/2015/1240"⟩, ⟨1394, "DU/2015/1240"⟩, ⟨1450, "DU/1974/141"⟩, ⟨1470, "DU/1974/141"⟩, ⟨1516, "DU/1960/168"⟩, ⟨1528, "DU/1974/141"⟩, ⟨1552, "DU/1964/296"⟩, ⟨1643, "DU/2016/65"⟩, ⟨1656, "DU/2005/565"⟩, ⟨1680, "DU/2005/565"⟩, ⟨1697, "DU/2017/60"⟩, ⟨1701, "DU/1998/1118"⟩, ⟨1705, "DU/1998/1118"⟩, ⟨1707, "DU/1998/1118"⟩, ⟨1708, "DU/1998/1118"⟩, ⟨1712, "DU/1991/425"⟩, ⟨1713, "DU/1998/1118"⟩, ⟨1713, "DU/1998/887"⟩, ⟨1714, "DU/1998/1118"⟩, ⟨1715, "DU/1998/1118"⟩, ⟨1717, "DU/1998/1118"⟩, ⟨1718, "DU/1998/1118"⟩, ⟨1720, "DU/1998/1118"⟩, ⟨1753, "DU/1974/141"⟩, ⟨1767, "DU/2011/814"⟩, ⟨1771, "DU/2017/59"⟩, ⟨1772, "DU/2011/814"⟩, ⟨1773, "DU/2017/59"⟩, ⟨1774, "DU/2017/59"⟩, ⟨1776, "DU/2017/2203"⟩, ⟨1778, "DU/2017/2203"⟩, ⟨1781, "DU/2017/2203"⟩, ⟨1786, "DU/2011/814"⟩, ⟨1787, "DU/2017/2203"⟩, ⟨1789, "DU/2011/814"⟩, ⟨1793, "DU/2017/2203"⟩, ⟨1801, "DU/2017/2203"⟩, ⟨1802, "DU/2011/814"⟩, ⟨1804, "DU/2017/2203"⟩, ⟨1805, "DU/2017/2203"⟩, ⟨1806, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1774, "DU/2003/1966"⟩, ⟨1835, "DU/1972/114"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_19

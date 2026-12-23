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
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨3, "DU/2022/1700"⟩, ⟨14, "DU/2017/59"⟩, ⟨15, "DU/2017/59"⟩, ⟨22, "DU/1991/234"⟩, ⟨39, "DU/2018/1668"⟩, ⟨40, "DU/2017/59"⟩, ⟨77, "DU/1991/234"⟩, ⟨124, "DU/1960/168"⟩, ⟨253, "DU/1960/168"⟩, ⟨277, "DU/1991/234"⟩, ⟨500, "DU/2005/565"⟩, ⟨685, "DU/1960/168"⟩, ⟨732, "DU/1998/1118"⟩, ⟨736, "DU/1998/1118"⟩, ⟨748, "DU/1974/141"⟩, ⟨753, "DU/1974/141"⟩, ⟨756, "DU/1998/1118"⟩, ⟨762, "DU/2023/1234"⟩, ⟨770, "DU/2011/814"⟩, ⟨775, "DU/2011/814"⟩, ⟨961, "DU/1992/428"⟩, ⟨966, "DU/2008/1505"⟩, ⟨1002, "DU/2025/1661"⟩, ⟨1061, "DU/1997/776"⟩, ⟨1067, "DU/1974/141"⟩, ⟨1119, "DU/1997/1080"⟩, ⟨1170, "DU/1997/553"⟩, ⟨1223, "DU/1974/141"⟩, ⟨1231, "DU/1974/141"⟩, ⟨1254, "DU/1974/141"⟩, ⟨1264, "DU/2015/1240"⟩, ⟨1282, "DU/2017/59"⟩, ⟨1288, "DU/2006/1658"⟩, ⟨1293, "DU/1974/141"⟩, ⟨1298, "DU/2025/620"⟩, ⟨1327, "DU/1997/593"⟩, ⟨1327, "DU/1974/141"⟩, ⟨1340, "DU/2004/2135"⟩, ⟨1348, "DU/1974/141"⟩, ⟨1373, "DU/2009/206"⟩, ⟨1388, "DU/2015/1240"⟩, ⟨1391, "DU/2015/1240"⟩, ⟨1447, "DU/1974/141"⟩, ⟨1467, "DU/1974/141"⟩, ⟨1513, "DU/1960/168"⟩, ⟨1525, "DU/1974/141"⟩, ⟨1549, "DU/1964/296"⟩, ⟨1640, "DU/2016/65"⟩, ⟨1653, "DU/2005/565"⟩, ⟨1677, "DU/2005/565"⟩, ⟨1694, "DU/2017/60"⟩, ⟨1698, "DU/1998/1118"⟩, ⟨1702, "DU/1998/1118"⟩, ⟨1704, "DU/1998/1118"⟩, ⟨1705, "DU/1998/1118"⟩, ⟨1709, "DU/1991/425"⟩, ⟨1710, "DU/1998/1118"⟩, ⟨1710, "DU/1998/887"⟩, ⟨1711, "DU/1998/1118"⟩, ⟨1712, "DU/1998/1118"⟩, ⟨1714, "DU/1998/1118"⟩, ⟨1715, "DU/1998/1118"⟩, ⟨1717, "DU/1998/1118"⟩, ⟨1750, "DU/1974/141"⟩, ⟨1764, "DU/2011/814"⟩, ⟨1768, "DU/2017/59"⟩, ⟨1769, "DU/2011/814"⟩, ⟨1770, "DU/2017/59"⟩, ⟨1771, "DU/2017/59"⟩, ⟨1773, "DU/2017/2203"⟩, ⟨1775, "DU/2017/2203"⟩, ⟨1778, "DU/2017/2203"⟩, ⟨1783, "DU/2011/814"⟩, ⟨1784, "DU/2017/2203"⟩, ⟨1786, "DU/2011/814"⟩, ⟨1790, "DU/2017/2203"⟩, ⟨1798, "DU/2017/2203"⟩, ⟨1799, "DU/2011/814"⟩, ⟨1801, "DU/2017/2203"⟩, ⟨1802, "DU/2017/2203"⟩, ⟨1803, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1771, "DU/2003/1966"⟩, ⟨1832, "DU/1972/114"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_19

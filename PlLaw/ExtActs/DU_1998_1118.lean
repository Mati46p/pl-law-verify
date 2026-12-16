import PlLaw.Ext

/-! DU/1998/1118: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1118
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1973/225" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/280" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/540" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2314" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/718" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2008/1507"⟩, ⟨25, "DU/1998/887"⟩, ⟨26, "DU/1998/887"⟩, ⟨79, "DU/1974/141"⟩, ⟨86, "DU/1974/141"⟩, ⟨103, "DU/1974/141"⟩, ⟨108, "DU/1974/141"⟩, ⟨122, "DU/2017/59"⟩, ⟨164, "DU/1964/296"⟩, ⟨188, "DU/1997/164"⟩, ⟨231, "DU/1982/19"⟩, ⟨245, "DU/1998/887"⟩, ⟨247, "DU/1982/19"⟩, ⟨248, "DU/1998/887"⟩, ⟨250, "DU/1982/19"⟩, ⟨280, "DU/1998/887"⟩, ⟨284, "DU/1998/887"⟩, ⟨305, "DU/1998/887"⟩, ⟨342, "DU/1982/19"⟩, ⟨344, "DU/1991/351"⟩, ⟨423, "DU/2011/981"⟩, ⟨512, "DU/2002/1673"⟩, ⟨597, "DU/1998/887"⟩, ⟨673, "DU/1994/36"⟩, ⟨673, "DU/1994/214"⟩, ⟨687, "DU/2002/1679"⟩, ⟨687, "DU/1974/141"⟩, ⟨728, "DU/1994/36"⟩, ⟨753, "DU/1974/117"⟩, ⟨754, "DU/1991/24"⟩, ⟨755, "DU/1994/36"⟩, ⟨756, "DU/1994/214"⟩, ⟨757, "DU/2002/1673"⟩, ⟨758, "DU/2002/1674"⟩, ⟨759, "DU/2023/658"⟩, ⟨763, "DU/2024/1674"⟩, ⟨765, "DU/2002/1673"⟩, ⟨770, "DU/1974/117"⟩, ⟨774, "DU/1991/75"⟩, ⟨786, "DU/1974/141"⟩, ⟨809, "DU/2010/1726"⟩, ⟨809, "DU/1998/1118"⟩, ⟨814, "DU/1974/141"⟩, ⟨845, "DU/2008/1507"⟩, ⟨913, "DU/1998/887"⟩, ⟨913, "DU/2008/1656"⟩, ⟨914, "DU/2008/1507"⟩, ⟨917, "DU/1998/887"⟩, ⟨920, "DU/1998/887"⟩, ⟨921, "DU/1998/887"⟩, ⟨950, "DU/2004/2135"⟩, ⟨954, "DU/1991/91"⟩, ⟨956, "DU/1960/168"⟩, ⟨970, "DU/1998/887"⟩, ⟨972, "DU/1998/887"⟩, ⟨1004, "DU/2011/1175"⟩, ⟨1008, "DU/2011/1175"⟩, ⟨1010, "DU/2011/1175"⟩, ⟨1012, "DU/2011/1175"⟩, ⟨1015, "DU/2011/1175"⟩, ⟨1031, "DU/2011/1175"⟩, ⟨1032, "DU/2011/1175"⟩, ⟨1087, "DU/2020/374"⟩, ⟨1088, "DU/1998/887"⟩, ⟨1089, "DU/2024/1674"⟩, ⟨1090, "DU/2007/1378"⟩, ⟨1095, "DU/2021/2314"⟩, ⟨1098, "DU/2023/1429"⟩, ⟨1099, "DU/2024/858"⟩, ⟨1103, "DU/2004/2135"⟩, ⟨1115, "DU/1966/151"⟩, ⟨1115, "DU/1964/296"⟩, ⟨1116, "DU/1964/296"⟩, ⟨1149, "DU/1964/296"⟩, ⟨1203, "DU/1990/206"⟩, ⟨1204, "DU/1990/540"⟩, ⟨1297, "DU/2020/1222"⟩, ⟨1315, "DU/1994/385"⟩, ⟨1321, "DU/1998/1118"⟩, ⟨1324, "DU/1982/19"⟩, ⟨1326, "DU/1997/769"⟩, ⟨1327, "DU/2016/2260"⟩, ⟨1331, "DU/2025/718"⟩, ⟨1332, "DU/2025/769"⟩, ⟨1333, "DU/2024/1243"⟩, ⟨1337, "DU/2025/1159"⟩, ⟨1350, "DU/2024/1674"⟩, ⟨1356, "DU/1996/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1090, "DU/1974/157"⟩, ⟨1090, "DU/2005/732"⟩, ⟨1306, "DU/1973/225"⟩, ⟨1307, "DU/1975/232"⟩, ⟨1309, "DU/1976/235"⟩, ⟨1310, "DU/1982/267"⟩, ⟨1311, "DU/1983/32"⟩, ⟨1312, "DU/1983/99"⟩, ⟨1313, "DU/1989/156"⟩, ⟨1314, "DU/1991/450"⟩, ⟨1316, "DU/1996/636"⟩, ⟨1357, "DU/1974/280"⟩, ⟨1358, "DU/1976/235"⟩, ⟨1359, "DU/1989/156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1118

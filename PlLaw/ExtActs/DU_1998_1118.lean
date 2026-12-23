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
  | "DU/1996/636" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2314" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2008/1507"⟩, ⟨25, "DU/1998/887"⟩, ⟨26, "DU/1998/887"⟩, ⟨92, "DU/1974/141"⟩, ⟨106, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨129, "DU/1974/141"⟩, ⟨143, "DU/2017/59"⟩, ⟨183, "DU/1964/296"⟩, ⟨207, "DU/1997/164"⟩, ⟨251, "DU/1982/19"⟩, ⟨265, "DU/1998/887"⟩, ⟨267, "DU/1982/19"⟩, ⟨269, "DU/1998/887"⟩, ⟨271, "DU/1982/19"⟩, ⟨302, "DU/1998/887"⟩, ⟨305, "DU/1998/887"⟩, ⟨326, "DU/1998/887"⟩, ⟨364, "DU/1982/19"⟩, ⟨366, "DU/1991/351"⟩, ⟨389, "DU/2000/948"⟩, ⟨446, "DU/2011/981"⟩, ⟨477, "DU/1997/681"⟩, ⟨535, "DU/2002/1673"⟩, ⟨623, "DU/1998/887"⟩, ⟨699, "DU/1994/36"⟩, ⟨699, "DU/1994/214"⟩, ⟨712, "DU/2002/1679"⟩, ⟨712, "DU/1974/141"⟩, ⟨752, "DU/1994/36"⟩, ⟨777, "DU/1974/117"⟩, ⟨778, "DU/1991/24"⟩, ⟨779, "DU/1994/36"⟩, ⟨780, "DU/1994/214"⟩, ⟨781, "DU/2002/1673"⟩, ⟨782, "DU/2002/1674"⟩, ⟨783, "DU/2023/658"⟩, ⟨787, "DU/2024/1674"⟩, ⟨789, "DU/2002/1673"⟩, ⟨794, "DU/1974/117"⟩, ⟨798, "DU/1991/75"⟩, ⟨810, "DU/1974/141"⟩, ⟨837, "DU/1974/141"⟩, ⟨868, "DU/2008/1507"⟩, ⟨937, "DU/1998/887"⟩, ⟨937, "DU/2008/1656"⟩, ⟨938, "DU/2008/1507"⟩, ⟨941, "DU/1998/887"⟩, ⟨944, "DU/1998/887"⟩, ⟨945, "DU/1998/887"⟩, ⟨976, "DU/2004/2135"⟩, ⟨980, "DU/1991/91"⟩, ⟨982, "DU/1960/168"⟩, ⟨996, "DU/1998/887"⟩, ⟨998, "DU/1998/887"⟩, ⟨1031, "DU/2011/1175"⟩, ⟨1035, "DU/2011/1175"⟩, ⟨1037, "DU/2011/1175"⟩, ⟨1040, "DU/2011/1175"⟩, ⟨1056, "DU/2011/1175"⟩, ⟨1057, "DU/2011/1175"⟩, ⟨1112, "DU/2020/374"⟩, ⟨1113, "DU/1998/887"⟩, ⟨1115, "DU/2024/1674"⟩, ⟨1116, "DU/2007/1378"⟩, ⟨1121, "DU/2021/2314"⟩, ⟨1124, "DU/2023/1429"⟩, ⟨1125, "DU/2024/858"⟩, ⟨1129, "DU/2004/2135"⟩, ⟨1141, "DU/1966/151"⟩, ⟨1141, "DU/1964/296"⟩, ⟨1142, "DU/1964/296"⟩, ⟨1175, "DU/1964/296"⟩, ⟨1259, "DU/1990/206"⟩, ⟨1260, "DU/1990/540"⟩, ⟨1362, "DU/2020/1222"⟩, ⟨1380, "DU/1994/385"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1116, "DU/1974/157"⟩, ⟨1116, "DU/2005/732"⟩, ⟨1371, "DU/1973/225"⟩, ⟨1372, "DU/1975/232"⟩, ⟨1374, "DU/1976/235"⟩, ⟨1375, "DU/1982/267"⟩, ⟨1376, "DU/1983/32"⟩, ⟨1377, "DU/1983/99"⟩, ⟨1378, "DU/1989/156"⟩, ⟨1379, "DU/1991/450"⟩, ⟨1381, "DU/1996/636"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1118

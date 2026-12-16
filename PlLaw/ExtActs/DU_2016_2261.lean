import PlLaw.Ext

/-! DU/2016/2261: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2261
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1313" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2023/1109" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1917" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2024/1026" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/37" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1860"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/2261"⟩, ⟨1, "DU/2023/1860"⟩, ⟨5, "DU/1960/168"⟩, ⟨44, "DU/2024/834"⟩, ⟨44, "DU/2016/2259"⟩, ⟨48, "DU/2016/2259"⟩, ⟨53, "DU/2016/2259"⟩, ⟨98, "DU/1964/296"⟩, ⟨99, "DU/2023/1720"⟩, ⟨99, "DU/2019/2019"⟩, ⟨111, "DU/2019/2019"⟩, ⟨152, "DU/2024/1089"⟩, ⟨152, "DU/2017/1529"⟩, ⟨196, "DU/2019/2019"⟩, ⟨202, "DU/2019/2019"⟩, ⟨206, "DU/2024/334"⟩, ⟨206, "DU/2001/1070"⟩, ⟨268, "DU/1964/93"⟩, ⟨272, "DU/2024/878"⟩, ⟨272, "DU/1974/141"⟩, ⟨278, "DU/1964/296"⟩, ⟨295, "DU/1974/141"⟩, ⟨296, "DU/2023/1667"⟩, ⟨296, "DU/2002/1679"⟩, ⟨310, "DU/2009/1240"⟩, ⟨340, "DU/2018/1668"⟩, ⟨349, "DU/2024/834"⟩, ⟨349, "DU/2006/1592"⟩, ⟨352, "DU/1974/141"⟩, ⟨363, "DU/1964/296"⟩, ⟨364, "DU/1982/214"⟩, ⟨392, "DU/1964/296"⟩, ⟨405, "DU/2022/1268"⟩, ⟨405, "DU/2023/1860"⟩, ⟨405, "DU/1982/124"⟩, ⟨414, "DU/2006/1592"⟩, ⟨423, "DU/1974/141"⟩, ⟨431, "DU/1974/141"⟩, ⟨448, "DU/1974/141"⟩, ⟨449, "DU/2024/863"⟩, ⟨449, "DU/2023/1429"⟩, ⟨449, "DU/2023/1672"⟩, ⟨449, "DU/2024/834"⟩, ⟨449, "DU/2024/858"⟩, ⟨449, "DU/1998/887"⟩, ⟨449, "DU/1998/1118"⟩, ⟨450, "DU/1998/1118"⟩, ⟨451, "DU/1998/887"⟩, ⟨458, "DU/1974/141"⟩, ⟨473, "DU/1982/124"⟩, ⟨478, "DU/1964/296"⟩, ⟨485, "DU/1964/296"⟩, ⟨486, "DU/1982/214"⟩, ⟨509, "DU/1964/296"⟩, ⟨558, "DU/1964/296"⟩, ⟨566, "DU/1997/555"⟩, ⟨627, "DU/2016/1579"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1109"⟩, ⟨5, "DU/2024/572"⟩, ⟨44, "DU/2024/125"⟩, ⟨98, "DU/2023/1550"⟩, ⟨99, "DU/2023/1605"⟩, ⟨152, "DU/2024/1026"⟩, ⟨268, "DU/2024/1061"⟩, ⟨272, "DU/2023/1465"⟩, ⟨296, "DU/2020/2207"⟩, ⟨310, "DU/2023/1270"⟩, ⟨340, "DU/2023/742"⟩, ⟨349, "DU/2024/273"⟩, ⟨364, "DU/2023/1917"⟩, ⟨405, "DU/2022/1184"⟩, ⟨449, "DU/2024/497"⟩, ⟨449, "DU/2023/1251"⟩, ⟨566, "DU/2024/37"⟩, ⟨627, "DU/2016/1313"⟩, ⟨627, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2261

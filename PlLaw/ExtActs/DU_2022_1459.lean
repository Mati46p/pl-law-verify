import PlLaw.Ext

/-! DU/2022/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1389" => .obowiazujacy
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/1466" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2023/1015" => .uchylony
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1917" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/624" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/756" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2024/104" => .uchylony
  | "DU/2024/273" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1459"⟩, ⟨0, "DU/2023/1369"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2022/1459"⟩, ⟨3, "DU/2023/1369"⟩, ⟨37, "DU/2023/1723"⟩, ⟨37, "DU/2023/1843"⟩, ⟨37, "DU/2017/1089"⟩, ⟨58, "DU/2018/1668"⟩, ⟨59, "DU/2006/1592"⟩, ⟨82, "DU/1974/141"⟩, ⟨84, "DU/2023/624"⟩, ⟨84, "DU/1981/101"⟩, ⟨106, "DU/2017/1089"⟩, ⟨118, "DU/1974/141"⟩, ⟨165, "DU/2005/114"⟩, ⟨181, "DU/2005/114"⟩, ⟨188, "DU/1982/214"⟩, ⟨188, "DU/1974/141"⟩, ⟨240, "DU/2018/1668"⟩, ⟨254, "DU/1974/141"⟩, ⟨261, "DU/2023/803"⟩, ⟨261, "DU/1960/168"⟩, ⟨284, "DU/2018/1668"⟩, ⟨360, "DU/1997/741"⟩, ⟨367, "DU/2006/1592"⟩, ⟨381, "DU/2018/1668"⟩, ⟨385, "DU/2018/1668"⟩, ⟨388, "DU/2018/1668"⟩, ⟨410, "DU/2022/1700"⟩, ⟨410, "DU/2009/504"⟩, ⟨439, "DU/2022/2674"⟩, ⟨439, "DU/2022/2770"⟩, ⟨439, "DU/2004/2135"⟩, ⟨442, "DU/2019/125"⟩, ⟨442, "DU/2022/1700"⟩, ⟨442, "DU/1990/179"⟩, ⟨442, "DU/2010/1228"⟩, ⟨452, "DU/2022/1389"⟩, ⟨452, "DU/2015/1485"⟩, ⟨453, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨37, "DU/2023/1015"⟩, ⟨58, "DU/2023/742"⟩, ⟨59, "DU/2024/273"⟩, ⟨82, "DU/2023/1465"⟩, ⟨165, "DU/2024/104"⟩, ⟨188, "DU/2023/1917"⟩, ⟨261, "DU/2023/775"⟩, ⟨360, "DU/2023/344"⟩, ⟨410, "DU/2022/1466"⟩, ⟨439, "DU/2022/2561"⟩, ⟨442, "DU/2023/171"⟩, ⟨442, "DU/2023/756"⟩, ⟨453, "DU/2022/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1459

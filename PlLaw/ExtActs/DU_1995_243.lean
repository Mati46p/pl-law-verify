import PlLaw.Ext

/-! DU/1995/243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1976/207" => .obowiazujacy
  | "DU/1984/116" => .obowiazujacy
  | "DU/1987/101" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/346" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1679" => .obowiazujacy
  | "DU/2008/851" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/955" => .uchylony
  | "DU/2020/2065" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2636" => .obowiazujacy
  | "DU/2023/1072" => .uchylony
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2024/1068" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1125" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/572" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1995/243"⟩, ⟨1, "DU/2024/834"⟩, ⟨5, "DU/1987/101"⟩, ⟨5, "DU/2005/1679"⟩, ⟨5, "DU/2005/1680"⟩, ⟨6, "DU/2000/346"⟩, ⟨8, "DU/2008/851"⟩, ⟨8, "DU/2008/852"⟩, ⟨8, "DU/2022/2636"⟩, ⟨10, "DU/2020/2065"⟩, ⟨10, "DU/2015/881"⟩, ⟨30, "DU/2022/1250"⟩, ⟨35, "DU/2023/1796"⟩, ⟨35, "DU/1997/44"⟩, ⟨36, "DU/2022/1250"⟩, ⟨37, "DU/2022/1250"⟩, ⟨43, "DU/2011/1368"⟩, ⟨44, "DU/2011/1368"⟩, ⟨59, "DU/2011/1368"⟩, ⟨64, "DU/2011/1368"⟩, ⟨127, "DU/2011/1368"⟩, ⟨130, "DU/2022/1250"⟩, ⟨179, "DU/2011/1368"⟩, ⟨215, "DU/2015/881"⟩, ⟨216, "DU/2015/881"⟩, ⟨274, "DU/2024/1222"⟩, ⟨274, "DU/2024/1089"⟩, ⟨274, "DU/2017/32"⟩, ⟨274, "DU/2016/542"⟩, ⟨275, "DU/2017/32"⟩, ⟨284, "DU/2023/1598"⟩, ⟨284, "DU/2023/1723"⟩, ⟨284, "DU/2009/11"⟩, ⟨348, "DU/2023/1597"⟩, ⟨348, "DU/2023/1688"⟩, ⟨348, "DU/2023/1852"⟩, ⟨348, "DU/2023/2029"⟩, ⟨348, "DU/2013/21"⟩, ⟨472, "DU/2013/21"⟩, ⟨498, "DU/2011/1368"⟩, ⟨530, "DU/1976/207"⟩, ⟨530, "DU/1976/208"⟩, ⟨530, "DU/1984/116"⟩, ⟨530, "DU/1984/117"⟩, ⟨592, "DU/1960/168"⟩, ⟨593, "DU/1960/168"⟩, ⟨594, "DU/1960/168"⟩, ⟨606, "DU/2015/881"⟩, ⟨663, "DU/1991/131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1072"⟩, ⟨43, "DU/2024/1068"⟩, ⟨274, "DU/2019/955"⟩, ⟨274, "DU/2022/1854"⟩, ⟨284, "DU/2023/1542"⟩, ⟨348, "DU/2023/1587"⟩, ⟨592, "DU/2024/572"⟩, ⟨663, "DU/2024/1125"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_243

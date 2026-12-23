import PlLaw.Ext

/-! DU/2022/2140: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2140
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/969" => .uchylony
  | "DU/2020/1329" => .uchylony
  | "DU/2020/1359" => .uchylony
  | "DU/2020/141" => .uchylony
  | "DU/2020/2085" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1744" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2270" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1155" => .obowiazujacy
  | "DU/2022/1205" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1324" => .uchylony
  | "DU/2022/1383" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1577" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1732" => .uchylony
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1964" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | "DU/2022/615" => .uchylony
  | "DU/2022/690" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/933" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2011/887"⟩, ⟨145, "DU/1964/59"⟩, ⟨148, "DU/1964/296"⟩, ⟨153, "DU/2022/1700"⟩, ⟨153, "DU/1974/141"⟩, ⟨165, "DU/2022/1155"⟩, ⟨165, "DU/1991/24"⟩, ⟨171, "DU/1999/636"⟩, ⟨172, "DU/2000/69"⟩, ⟨173, "DU/2022/1265"⟩, ⟨173, "DU/2003/2255"⟩, ⟨178, "DU/2004/593"⟩, ⟨179, "DU/2022/830"⟩, ⟨179, "DU/2022/1079"⟩, ⟨179, "DU/2022/1383"⟩, ⟨179, "DU/2022/1561"⟩, ⟨179, "DU/2022/1812"⟩, ⟨182, "DU/2004/2135"⟩, ⟨185, "DU/2022/1812"⟩, ⟨185, "DU/2006/651"⟩, ⟨186, "DU/2007/1378"⟩, ⟨187, "DU/2022/1383"⟩, ⟨187, "DU/2011/235"⟩, ⟨199, "DU/2014/1863"⟩, ⟨209, "DU/2016/195"⟩, ⟨212, "DU/2016/1860"⟩, ⟨215, "DU/2021/1981"⟩, ⟨222, "DU/2022/1812"⟩, ⟨232, "DU/2022/1700"⟩, ⟨261, "DU/2022/1692"⟩, ⟨261, "DU/2022/1725"⟩, ⟨261, "DU/2022/1747"⟩, ⟨261, "DU/2022/1768"⟩, ⟨261, "DU/2022/1964"⟩, ⟨261, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/447"⟩, ⟨145, "DU/2020/1359"⟩, ⟨148, "DU/2021/1805"⟩, ⟨153, "DU/2022/1510"⟩, ⟨165, "DU/2022/933"⟩, ⟨171, "DU/2022/1732"⟩, ⟨172, "DU/2020/141"⟩, ⟨173, "DU/2022/615"⟩, ⟨178, "DU/2021/2268"⟩, ⟨179, "DU/2022/690"⟩, ⟨179, "DU/2004/1001"⟩, ⟨182, "DU/2021/1285"⟩, ⟨185, "DU/2020/2085"⟩, ⟨186, "DU/2022/1205"⟩, ⟨187, "DU/2022/1324"⟩, ⟨199, "DU/2021/1744"⟩, ⟨209, "DU/2022/1577"⟩, ⟨212, "DU/2020/1329"⟩, ⟨216, "DU/2021/2270"⟩, ⟨232, "DU/2018/969"⟩, ⟨232, "DU/1982/228"⟩, ⟨261, "DU/2022/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2140

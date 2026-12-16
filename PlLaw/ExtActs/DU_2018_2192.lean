import PlLaw.Ext

/-! DU/2018/2192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/743" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2023/148" => .obowiazujacy
  | "DU/2023/2194" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/113" => .uchylony
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1411" => .obowiazujacy
  | "DU/2024/1494" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1649" => .uchylony
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/296" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/2192"⟩, ⟨1, "DU/2024/863"⟩, ⟨2, "DU/2024/1089"⟩, ⟨3, "DU/2024/1615"⟩, ⟨4, "DU/2024/1572"⟩, ⟨6, "DU/2024/863"⟩, ⟨7, "DU/2024/1089"⟩, ⟨8, "DU/2024/1615"⟩, ⟨9, "DU/2024/1572"⟩, ⟨14, "DU/2024/1411"⟩, ⟨14, "DU/2019/1696"⟩, ⟨15, "DU/2024/1635"⟩, ⟨15, "DU/2022/1812"⟩, ⟨17, "DU/2024/858"⟩, ⟨17, "DU/2024/1089"⟩, ⟨17, "DU/2024/1165"⟩, ⟨17, "DU/2024/1494"⟩, ⟨17, "DU/1997/776"⟩, ⟨21, "DU/1991/350"⟩, ⟨23, "DU/2024/1572"⟩, ⟨23, "DU/2024/1717"⟩, ⟨23, "DU/2009/1240"⟩, ⟨24, "DU/2024/863"⟩, ⟨24, "DU/2024/1243"⟩, ⟨24, "DU/2024/1615"⟩, ⟨24, "DU/1998/887"⟩, ⟨25, "DU/2019/1622"⟩, ⟨28, "DU/2019/1622"⟩, ⟨31, "DU/2003/1268"⟩, ⟨32, "DU/2024/1615"⟩, ⟨32, "DU/2003/1268"⟩, ⟨36, "DU/2023/148"⟩, ⟨36, "DU/2016/1155"⟩, ⟨39, "DU/1998/887"⟩, ⟨56, "DU/2019/1696"⟩, ⟨59, "DU/2022/1812"⟩, ⟨62, "DU/2019/1622"⟩, ⟨65, "DU/2003/1268"⟩, ⟨66, "DU/2003/1268"⟩, ⟨88, "DU/2024/1572"⟩, ⟨88, "DU/2024/1717"⟩, ⟨94, "DU/2009/1240"⟩, ⟨149, "DU/1960/168"⟩, ⟨169, "DU/2009/1240"⟩, ⟨170, "DU/2009/1240"⟩, ⟨178, "DU/2022/1812"⟩, ⟨184, "DU/2019/743"⟩, ⟨186, "DU/2009/1240"⟩, ⟨187, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/296"⟩, ⟨15, "DU/2024/113"⟩, ⟨17, "DU/2024/44"⟩, ⟨21, "DU/2024/226"⟩, ⟨23, "DU/2024/1530"⟩, ⟨24, "DU/2024/497"⟩, ⟨25, "DU/2024/1649"⟩, ⟨31, "DU/2023/2194"⟩, ⟨32, "DU/2023/2194"⟩, ⟨149, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2192

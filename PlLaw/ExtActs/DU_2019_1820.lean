import PlLaw.Ext

/-! DU/2019/1820: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1820
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1026" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2020/2219" => .uchylony
  | "DU/2021/1850" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2123" => .uchylony
  | "DU/2022/2702" => .uchylony
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/437" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1144" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1304" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1516" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1545" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/181" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/2053" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/342" => .uchylony
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/624" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/901" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/37" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/181"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/1820"⟩, ⟨1, "DU/2023/181"⟩, ⟨5, "DU/1997/553"⟩, ⟨13, "DU/2023/1606"⟩, ⟨13, "DU/2016/862"⟩, ⟨21, "DU/1997/553"⟩, ⟨32, "DU/2023/1617"⟩, ⟨32, "DU/2023/1831"⟩, ⟨32, "DU/2023/1972"⟩, ⟨32, "DU/1997/152"⟩, ⟨33, "DU/2023/1675"⟩, ⟨33, "DU/2023/1692"⟩, ⟨33, "DU/2023/1972"⟩, ⟨33, "DU/2009/417"⟩, ⟨34, "DU/2022/2705"⟩, ⟨34, "DU/2023/185"⟩, ⟨34, "DU/2023/1234"⟩, ⟨34, "DU/2011/1039"⟩, ⟨35, "DU/2023/1972"⟩, ⟨35, "DU/1991/179"⟩, ⟨36, "DU/2023/1972"⟩, ⟨36, "DU/1994/535"⟩, ⟨37, "DU/2019/1026"⟩, ⟨37, "DU/2001/763"⟩, ⟨38, "DU/2023/1693"⟩, ⟨38, "DU/2023/1938"⟩, ⟨38, "DU/2023/2760"⟩, ⟨38, "DU/2004/593"⟩, ⟨40, "DU/2009/417"⟩, ⟨41, "DU/2022/437"⟩, ⟨41, "DU/1997/593"⟩, ⟨61, "DU/2022/902"⟩, ⟨61, "DU/2001/1198"⟩, ⟨77, "DU/1974/141"⟩, ⟨84, "DU/2023/1088"⟩, ⟨84, "DU/2023/1234"⟩, ⟨84, "DU/2023/1672"⟩, ⟨84, "DU/2023/1872"⟩, ⟨84, "DU/2023/2005"⟩, ⟨84, "DU/2018/1668"⟩, ⟨86, "DU/2023/2053"⟩, ⟨86, "DU/1992/450"⟩, ⟨87, "DU/2023/497"⟩, ⟨87, "DU/2023/1195"⟩, ⟨87, "DU/2023/1872"⟩, ⟨87, "DU/2006/1592"⟩, ⟨89, "DU/2023/624"⟩, ⟨89, "DU/1981/101"⟩, ⟨94, "DU/2006/1592"⟩, ⟨135, "DU/1981/101"⟩, ⟨196, "DU/1997/555"⟩, ⟨205, "DU/1997/555"⟩, ⟨206, "DU/1997/555"⟩, ⟨207, "DU/2022/1700"⟩, ⟨207, "DU/2023/289"⟩, ⟨207, "DU/2023/1860"⟩, ⟨218, "DU/1997/553"⟩, ⟨255, "DU/1997/553"⟩, ⟨294, "DU/1997/553"⟩, ⟨355, "DU/1964/296"⟩, ⟨356, "DU/1964/296"⟩, ⟨357, "DU/1964/296"⟩, ⟨358, "DU/2023/1532"⟩, ⟨358, "DU/2023/1860"⟩, ⟨358, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2219"⟩, ⟨5, "DU/2024/17"⟩, ⟨13, "DU/2023/1304"⟩, ⟨32, "DU/2023/1516"⟩, ⟨33, "DU/2023/1545"⟩, ⟨34, "DU/2022/2702"⟩, ⟨35, "DU/2021/1850"⟩, ⟨36, "DU/2022/2123"⟩, ⟨38, "DU/2023/901"⟩, ⟨77, "DU/2023/1465"⟩, ⟨84, "DU/2023/742"⟩, ⟨87, "DU/2023/342"⟩, ⟨196, "DU/2024/37"⟩, ⟨355, "DU/2023/1550"⟩, ⟨358, "DU/2023/1144"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1820

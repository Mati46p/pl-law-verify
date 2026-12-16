import PlLaw.Ext

/-! DU/2021/432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/1787" => .uchylony
  | "DU/2020/984" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1656" => .uchylony
  | "DU/2021/1820" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1867" => .uchylony
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2268" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2022/1006" => .uchylony
  | "DU/2022/1051" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1155" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1340" => .uchylony
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2039" => .obowiazujacy
  | "DU/2022/240" => .uchylony
  | "DU/2022/301" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2022/520" => .uchylony
  | "DU/2022/615" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/755" => .obowiazujacy
  | "DU/2022/933" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/432"⟩, ⟨0, "DU/2022/1358"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/432"⟩, ⟨3, "DU/2022/1358"⟩, ⟨6, "DU/2022/655"⟩, ⟨6, "DU/1974/117"⟩, ⟨7, "DU/2022/1155"⟩, ⟨7, "DU/1991/24"⟩, ⟨8, "DU/2022/2039"⟩, ⟨8, "DU/1991/75"⟩, ⟨9, "DU/2022/655"⟩, ⟨9, "DU/2022/1115"⟩, ⟨9, "DU/1994/36"⟩, ⟨10, "DU/1994/214"⟩, ⟨11, "DU/2022/1504"⟩, ⟨11, "DU/1998/1118"⟩, ⟨12, "DU/2021/1621"⟩, ⟨12, "DU/2021/1834"⟩, ⟨12, "DU/2022/755"⟩, ⟨12, "DU/2002/1673"⟩, ⟨13, "DU/2002/1674"⟩, ⟨14, "DU/2003/1268"⟩, ⟨15, "DU/2004/1252"⟩, ⟨16, "DU/2021/1820"⟩, ⟨16, "DU/2006/1824"⟩, ⟨17, "DU/2018/926"⟩, ⟨17, "DU/2008/1507"⟩, ⟨18, "DU/2022/1700"⟩, ⟨18, "DU/2008/1656"⟩, ⟨19, "DU/2009/800"⟩, ⟨20, "DU/2012/637"⟩, ⟨20, "DU/2017/38"⟩, ⟨21, "DU/2019/303"⟩, ⟨42, "DU/1991/350"⟩, ⟨43, "DU/2022/1561"⟩, ⟨43, "DU/2001/734"⟩, ⟨44, "DU/2004/593"⟩, ⟨45, "DU/2022/1692"⟩, ⟨45, "DU/2022/1967"⟩, ⟨45, "DU/2019/1622"⟩, ⟨46, "DU/2003/1268"⟩, ⟨47, "DU/2022/1265"⟩, ⟨47, "DU/2003/2255"⟩, ⟨50, "DU/1991/350"⟩, ⟨51, "DU/2004/2135"⟩, ⟨53, "DU/1991/24"⟩, ⟨54, "DU/1994/36"⟩, ⟨55, "DU/1994/214"⟩, ⟨56, "DU/1998/1118"⟩, ⟨58, "DU/2022/1812"⟩, ⟨58, "DU/2018/2192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2021/1656"⟩, ⟨7, "DU/2022/933"⟩, ⟨9, "DU/2022/520"⟩, ⟨10, "DU/2022/1626"⟩, ⟨11, "DU/2022/504"⟩, ⟨12, "DU/2019/1205"⟩, ⟨13, "DU/2020/984"⟩, ⟨14, "DU/2022/240"⟩, ⟨15, "DU/2021/1867"⟩, ⟨18, "DU/2022/1340"⟩, ⟨19, "DU/2022/301"⟩, ⟨21, "DU/2022/1051"⟩, ⟨42, "DU/2021/1128"⟩, ⟨43, "DU/2021/2021"⟩, ⟨44, "DU/2021/2268"⟩, ⟨45, "DU/2022/1006"⟩, ⟨47, "DU/2022/615"⟩, ⟨51, "DU/2021/1285"⟩, ⟨58, "DU/2020/1787"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_432

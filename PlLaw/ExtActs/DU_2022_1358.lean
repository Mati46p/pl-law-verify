import PlLaw.Ext

/-! DU/2022/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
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
  | "DU/2012/855" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/1787" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/723" => .uchylony
  | "DU/2020/984" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1656" => .uchylony
  | "DU/2021/1808" => .uchylony
  | "DU/2021/1820" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1858" => .uchylony
  | "DU/2021/1867" => .uchylony
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2270" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2439" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1006" => .uchylony
  | "DU/2022/1051" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1155" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1340" => .uchylony
  | "DU/2022/240" => .uchylony
  | "DU/2022/301" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2022/520" => .uchylony
  | "DU/2022/615" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/755" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | "DU/2022/933" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2022/655"⟩, ⟨2, "DU/1974/117"⟩, ⟨3, "DU/2022/1155"⟩, ⟨3, "DU/1991/24"⟩, ⟨4, "DU/2022/655"⟩, ⟨4, "DU/1991/75"⟩, ⟨5, "DU/2022/655"⟩, ⟨5, "DU/2022/1115"⟩, ⟨5, "DU/1994/36"⟩, ⟨6, "DU/2020/2320"⟩, ⟨6, "DU/2021/2333"⟩, ⟨6, "DU/2021/2448"⟩, ⟨6, "DU/2021/2490"⟩, ⟨6, "DU/2022/1115"⟩, ⟨6, "DU/1994/214"⟩, ⟨7, "DU/1998/1118"⟩, ⟨8, "DU/2021/1621"⟩, ⟨8, "DU/2021/1834"⟩, ⟨8, "DU/2022/755"⟩, ⟨8, "DU/2002/1673"⟩, ⟨9, "DU/2002/1674"⟩, ⟨10, "DU/2003/1268"⟩, ⟨11, "DU/2004/1252"⟩, ⟨12, "DU/2021/1820"⟩, ⟨12, "DU/2006/1824"⟩, ⟨13, "DU/2018/926"⟩, ⟨13, "DU/2008/1507"⟩, ⟨14, "DU/2008/1656"⟩, ⟨15, "DU/2009/800"⟩, ⟨16, "DU/2012/637"⟩, ⟨16, "DU/2017/38"⟩, ⟨17, "DU/2019/303"⟩, ⟨41, "DU/1991/350"⟩, ⟨42, "DU/2001/734"⟩, ⟨43, "DU/2022/1"⟩, ⟨43, "DU/2022/66"⟩, ⟨43, "DU/2022/1079"⟩, ⟨43, "DU/2004/593"⟩, ⟨44, "DU/2019/1622"⟩, ⟨45, "DU/2022/1265"⟩, ⟨45, "DU/2003/2255"⟩, ⟨47, "DU/2004/2135"⟩, ⟨49, "DU/1991/24"⟩, ⟨50, "DU/1994/36"⟩, ⟨51, "DU/1994/214"⟩, ⟨52, "DU/1998/1118"⟩, ⟨54, "DU/2018/2192"⟩, ⟨61, "DU/1991/350"⟩, ⟨62, "DU/2021/2447"⟩, ⟨62, "DU/2022/830"⟩, ⟨62, "DU/2022/872"⟩, ⟨62, "DU/1997/939"⟩, ⟨63, "DU/2012/855"⟩, ⟨64, "DU/2021/2105"⟩, ⟨64, "DU/2020/321"⟩, ⟨65, "DU/2021/432"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2021/1656"⟩, ⟨3, "DU/2022/933"⟩, ⟨4, "DU/2021/1858"⟩, ⟨5, "DU/2022/520"⟩, ⟨6, "DU/2020/723"⟩, ⟨7, "DU/2022/504"⟩, ⟨8, "DU/2019/1205"⟩, ⟨9, "DU/2020/984"⟩, ⟨10, "DU/2022/240"⟩, ⟨11, "DU/2021/1867"⟩, ⟨14, "DU/2022/1340"⟩, ⟨15, "DU/2022/301"⟩, ⟨17, "DU/2022/1051"⟩, ⟨41, "DU/2021/1128"⟩, ⟨42, "DU/2021/2021"⟩, ⟨43, "DU/2021/2268"⟩, ⟨43, "DU/2021/2270"⟩, ⟨44, "DU/2022/1006"⟩, ⟨45, "DU/2022/615"⟩, ⟨47, "DU/2021/1285"⟩, ⟨54, "DU/2020/1787"⟩, ⟨61, "DU/2021/1128"⟩, ⟨62, "DU/2021/2439"⟩, ⟨63, "DU/2022/924"⟩, ⟨64, "DU/2021/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1358

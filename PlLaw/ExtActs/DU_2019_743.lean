import PlLaw.Ext

/-! DU/2019/743: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_743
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
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/1924" => .uchylony
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2407" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/743" => .obowiazujacy
  | "DU/2020/984" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1656" => .uchylony
  | "DU/2021/1820" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1858" => .uchylony
  | "DU/2021/1867" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2270" => .uchylony
  | "DU/2022/1051" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1155" => .obowiazujacy
  | "DU/2022/1205" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/743"⟩, ⟨0, "DU/2021/1162"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2019/743"⟩, ⟨3, "DU/2021/1162"⟩, ⟨8, "DU/2022/655"⟩, ⟨8, "DU/1974/117"⟩, ⟨9, "DU/2022/1155"⟩, ⟨9, "DU/1991/24"⟩, ⟨10, "DU/2022/655"⟩, ⟨10, "DU/1991/75"⟩, ⟨11, "DU/2022/655"⟩, ⟨11, "DU/2022/1115"⟩, ⟨11, "DU/1994/36"⟩, ⟨12, "DU/1994/214"⟩, ⟨13, "DU/1998/1118"⟩, ⟨14, "DU/2021/1621"⟩, ⟨14, "DU/2021/1834"⟩, ⟨14, "DU/2022/755"⟩, ⟨14, "DU/2002/1673"⟩, ⟨15, "DU/2002/1674"⟩, ⟨16, "DU/2003/1268"⟩, ⟨17, "DU/2004/1252"⟩, ⟨18, "DU/2021/1820"⟩, ⟨18, "DU/2006/1824"⟩, ⟨19, "DU/2018/926"⟩, ⟨19, "DU/2008/1507"⟩, ⟨20, "DU/2021/1621"⟩, ⟨20, "DU/2022/755"⟩, ⟨20, "DU/2008/1656"⟩, ⟨21, "DU/2009/800"⟩, ⟨22, "DU/2012/637"⟩, ⟨22, "DU/2017/38"⟩, ⟨23, "DU/2019/303"⟩, ⟨42, "DU/1991/350"⟩, ⟨43, "DU/2001/734"⟩, ⟨44, "DU/2022/1265"⟩, ⟨44, "DU/2003/2255"⟩, ⟨45, "DU/2004/593"⟩, ⟨46, "DU/2007/1378"⟩, ⟨47, "DU/2021/1162"⟩, ⟨47, "DU/2021/1981"⟩, ⟨47, "DU/2016/195"⟩, ⟨49, "DU/2003/1268"⟩, ⟨52, "DU/1991/350"⟩, ⟨53, "DU/2004/2135"⟩, ⟨55, "DU/1991/24"⟩, ⟨56, "DU/1994/36"⟩, ⟨57, "DU/1994/214"⟩, ⟨58, "DU/1998/1118"⟩, ⟨60, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2021/1656"⟩, ⟨9, "DU/2022/933"⟩, ⟨10, "DU/2021/1858"⟩, ⟨11, "DU/2022/520"⟩, ⟨13, "DU/2022/504"⟩, ⟨14, "DU/2019/1205"⟩, ⟨15, "DU/2020/984"⟩, ⟨16, "DU/2022/240"⟩, ⟨17, "DU/2021/1867"⟩, ⟨20, "DU/2018/1924"⟩, ⟨21, "DU/2022/301"⟩, ⟨23, "DU/2022/1051"⟩, ⟨42, "DU/2021/1128"⟩, ⟨43, "DU/2021/2021"⟩, ⟨44, "DU/2022/615"⟩, ⟨45, "DU/2021/2268"⟩, ⟨45, "DU/2021/2270"⟩, ⟨46, "DU/2022/1205"⟩, ⟨47, "DU/2019/2407"⟩, ⟨47, "DU/2021/2270"⟩, ⟨53, "DU/2021/1285"⟩, ⟨60, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_743

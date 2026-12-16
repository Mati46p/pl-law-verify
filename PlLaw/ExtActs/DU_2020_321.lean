import PlLaw.Ext

/-! DU/2020/321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_321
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
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/984" => .uchylony
  | "DU/2021/1820" => .obowiazujacy
  | "DU/2022/1051" => .uchylony
  | "DU/2022/2039" => .obowiazujacy
  | "DU/2022/2189" => .uchylony
  | "DU/2022/2575" => .uchylony
  | "DU/2023/1100" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1280" => .uchylony
  | "DU/2023/1335" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/164" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1999" => .uchylony
  | "DU/2023/2194" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/901" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/242" => .uchylony
  | "DU/2024/245" => .uchylony
  | "DU/2024/256" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/90" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1407"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2020/321"⟩, ⟨1, "DU/2023/1407"⟩, ⟨5, "DU/1974/117"⟩, ⟨6, "DU/1991/24"⟩, ⟨7, "DU/2022/2039"⟩, ⟨7, "DU/1991/75"⟩, ⟨8, "DU/1994/36"⟩, ⟨9, "DU/2023/1429"⟩, ⟨9, "DU/2023/1834"⟩, ⟨9, "DU/1994/214"⟩, ⟨10, "DU/2023/1429"⟩, ⟨10, "DU/2023/1672"⟩, ⟨10, "DU/1998/1118"⟩, ⟨11, "DU/2002/1673"⟩, ⟨12, "DU/2002/1674"⟩, ⟨13, "DU/2003/1268"⟩, ⟨14, "DU/2004/1252"⟩, ⟨15, "DU/2021/1820"⟩, ⟨15, "DU/2006/1824"⟩, ⟨17, "DU/2018/926"⟩, ⟨17, "DU/2008/1507"⟩, ⟨18, "DU/2023/1667"⟩, ⟨18, "DU/2008/1656"⟩, ⟨19, "DU/2009/800"⟩, ⟨20, "DU/2012/637"⟩, ⟨20, "DU/2017/38"⟩, ⟨21, "DU/2019/303"⟩, ⟨29, "DU/1998/1118"⟩, ⟨41, "DU/2023/1335"⟩, ⟨41, "DU/2001/734"⟩, ⟨42, "DU/2023/1693"⟩, ⟨42, "DU/2023/1938"⟩, ⟨42, "DU/2023/2760"⟩, ⟨42, "DU/2024/743"⟩, ⟨42, "DU/2004/593"⟩, ⟨43, "DU/2019/1622"⟩, ⟨44, "DU/2003/1268"⟩, ⟨45, "DU/2003/2255"⟩, ⟨48, "DU/2024/232"⟩, ⟨48, "DU/1991/350"⟩, ⟨49, "DU/2004/2135"⟩, ⟨51, "DU/1991/24"⟩, ⟨52, "DU/1994/36"⟩, ⟨53, "DU/1994/214"⟩, ⟨54, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2575"⟩, ⟨5, "DU/2023/1100"⟩, ⟨6, "DU/2024/90"⟩, ⟨8, "DU/2024/242"⟩, ⟨9, "DU/2023/1280"⟩, ⟨10, "DU/2023/1251"⟩, ⟨11, "DU/2022/2189"⟩, ⟨12, "DU/2020/984"⟩, ⟨13, "DU/2023/2194"⟩, ⟨14, "DU/2023/1999"⟩, ⟨18, "DU/2023/164"⟩, ⟨19, "DU/2024/245"⟩, ⟨21, "DU/2022/1051"⟩, ⟨42, "DU/2023/901"⟩, ⟨43, "DU/2024/256"⟩, ⟨45, "DU/2024/323"⟩, ⟨48, "DU/2024/226"⟩, ⟨49, "DU/2024/146"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_321

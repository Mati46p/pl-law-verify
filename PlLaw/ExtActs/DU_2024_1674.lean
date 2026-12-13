import PlLaw.Ext

/-! DU/2024/1674: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1674
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/984" => .uchylony
  | "DU/2021/1820" => .obowiazujacy
  | "DU/2022/1051" => .uchylony
  | "DU/2022/2039" => .obowiazujacy
  | "DU/2022/2189" => .uchylony
  | "DU/2022/2250" => .uchylony
  | "DU/2023/1100" => .uchylony
  | "DU/2023/2194" => .uchylony
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1121" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1631" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/242" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/390" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/622" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/90" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2024/1243"⟩, ⟨2, "DU/1974/117"⟩, ⟨3, "DU/2024/1243"⟩, ⟨3, "DU/1991/24"⟩, ⟨4, "DU/2022/2039"⟩, ⟨4, "DU/1991/75"⟩, ⟨5, "DU/2024/1243"⟩, ⟨5, "DU/1994/36"⟩, ⟨6, "DU/2024/1243"⟩, ⟨6, "DU/2024/1562"⟩, ⟨6, "DU/1994/214"⟩, ⟨7, "DU/1997/753"⟩, ⟨8, "DU/1998/1118"⟩, ⟨9, "DU/2024/334"⟩, ⟨9, "DU/2001/1070"⟩, ⟨10, "DU/2024/1243"⟩, ⟨10, "DU/2002/1673"⟩, ⟨11, "DU/2024/1243"⟩, ⟨11, "DU/2002/1674"⟩, ⟨12, "DU/2024/1615"⟩, ⟨12, "DU/2003/1268"⟩, ⟨13, "DU/2021/1820"⟩, ⟨13, "DU/2006/1824"⟩, ⟨14, "DU/2016/177"⟩, ⟨15, "DU/2024/622"⟩, ⟨15, "DU/2018/5"⟩, ⟨16, "DU/2019/303"⟩, ⟨17, "DU/2023/658"⟩, ⟨19, "DU/1991/350"⟩, ⟨32, "DU/1991/350"⟩, ⟨34, "DU/2024/863"⟩, ⟨34, "DU/2024/1243"⟩, ⟨34, "DU/2024/1615"⟩, ⟨34, "DU/1998/887"⟩, ⟨39, "DU/1998/1118"⟩, ⟨49, "DU/1960/168"⟩, ⟨52, "DU/1991/350"⟩, ⟨53, "DU/2024/858"⟩, ⟨53, "DU/2024/1222"⟩, ⟨53, "DU/2024/1593"⟩, ⟨53, "DU/2024/1615"⟩, ⟨53, "DU/2004/2135"⟩, ⟨55, "DU/1991/24"⟩, ⟨56, "DU/1994/36"⟩, ⟨57, "DU/1994/214"⟩, ⟨58, "DU/1997/753"⟩, ⟨59, "DU/1998/1118"⟩, ⟨60, "DU/2001/1070"⟩, ⟨61, "DU/2016/177"⟩, ⟨62, "DU/2018/5"⟩, ⟨71, "DU/1998/1118"⟩, ⟨72, "DU/2024/1243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2023/1100"⟩, ⟨3, "DU/2024/90"⟩, ⟨5, "DU/2024/242"⟩, ⟨6, "DU/2024/1121"⟩, ⟨7, "DU/2022/2250"⟩, ⟨8, "DU/2024/1631"⟩, ⟨10, "DU/2022/2189"⟩, ⟨11, "DU/2020/984"⟩, ⟨12, "DU/2023/2194"⟩, ⟨14, "DU/2024/390"⟩, ⟨16, "DU/2022/1051"⟩, ⟨19, "DU/2024/226"⟩, ⟨34, "DU/2024/497"⟩, ⟨49, "DU/2024/572"⟩, ⟨53, "DU/2024/146"⟩, ⟨71, "DU/2024/1631"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1674

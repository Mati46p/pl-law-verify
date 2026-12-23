import PlLaw.Ext

/-! DU/2021/353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/128" => .uchylony
  | "DU/2018/1924" => .uchylony
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1168" => .uchylony
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/2215" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1725" => .uchylony
  | "DU/2020/1790" => .uchylony
  | "DU/2020/1936" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/319" => .uchylony
  | "DU/2020/517" => .uchylony
  | "DU/2020/586" => .uchylony
  | "DU/2020/619" => .uchylony
  | "DU/2020/723" => .uchylony
  | "DU/2021/266" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨1, "DU/1974/117"⟩, ⟨2, "DU/2004/1252"⟩, ⟨5, "DU/2020/1578"⟩, ⟨5, "DU/2015/693"⟩, ⟨6, "DU/2019/1622"⟩, ⟨25, "DU/1991/24"⟩, ⟨26, "DU/2020/2320"⟩, ⟨26, "DU/1994/36"⟩, ⟨27, "DU/2020/2320"⟩, ⟨27, "DU/1994/214"⟩, ⟨28, "DU/1998/1118"⟩, ⟨29, "DU/2002/1673"⟩, ⟨30, "DU/2004/1252"⟩, ⟨31, "DU/2018/926"⟩, ⟨31, "DU/2008/1507"⟩, ⟨32, "DU/2008/1656"⟩, ⟨33, "DU/2009/800"⟩, ⟨34, "DU/2012/637"⟩, ⟨34, "DU/2017/38"⟩, ⟨35, "DU/2019/303"⟩, ⟨37, "DU/1974/117"⟩, ⟨38, "DU/2021/4"⟩, ⟨38, "DU/1982/19"⟩, ⟨39, "DU/1991/75"⟩, ⟨40, "DU/1994/537"⟩, ⟨41, "DU/1996/395"⟩, ⟨42, "DU/1998/1118"⟩, ⟨43, "DU/2020/1578"⟩, ⟨43, "DU/2015/693"⟩, ⟨57, "DU/1982/19"⟩, ⟨58, "DU/1991/75"⟩, ⟨59, "DU/1994/214"⟩, ⟨60, "DU/1994/537"⟩, ⟨61, "DU/1996/395"⟩, ⟨62, "DU/1998/1118"⟩, ⟨63, "DU/2015/693"⟩, ⟨65, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/291"⟩, ⟨1, "DU/2020/1790"⟩, ⟨2, "DU/2020/1725"⟩, ⟨5, "DU/2020/319"⟩, ⟨6, "DU/2020/1936"⟩, ⟨25, "DU/2021/266"⟩, ⟨26, "DU/2020/586"⟩, ⟨27, "DU/2020/723"⟩, ⟨28, "DU/2021/291"⟩, ⟨29, "DU/2019/1205"⟩, ⟨30, "DU/2020/1725"⟩, ⟨32, "DU/2018/1924"⟩, ⟨33, "DU/2018/128"⟩, ⟨37, "DU/2020/1790"⟩, ⟨38, "DU/2019/2215"⟩, ⟨39, "DU/2020/517"⟩, ⟨40, "DU/2020/619"⟩, ⟨41, "DU/2019/1168"⟩, ⟨43, "DU/2020/319"⟩, ⟨65, "DU/2021/305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_353

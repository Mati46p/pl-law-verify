import PlLaw.Ext

/-! DU/1999/549: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_549
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/43" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/938" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2018/1802" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2021/1249" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/2123" => .uchylony
  | "DU/2022/2378" => .obowiazujacy
  | "DU/2022/2516" => .uchylony
  | "DU/2022/437" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1266" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1516" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1743" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2048" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/294" => .uchylony
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2024/145" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/549"⟩, ⟨1, "DU/2023/289"⟩, ⟨1, "DU/2023/535"⟩, ⟨2, "DU/2023/803"⟩, ⟨3, "DU/2023/535"⟩, ⟨4, "DU/2023/1030"⟩, ⟨5, "DU/2023/1532"⟩, ⟨7, "DU/2023/289"⟩, ⟨7, "DU/2023/535"⟩, ⟨8, "DU/2023/803"⟩, ⟨9, "DU/2023/535"⟩, ⟨10, "DU/2023/1030"⟩, ⟨11, "DU/2023/1532"⟩, ⟨19, "DU/2018/1802"⟩, ⟨19, "DU/2014/295"⟩, ⟨20, "DU/2021/255"⟩, ⟨22, "DU/2022/2378"⟩, ⟨22, "DU/2002/1007"⟩, ⟨145, "DU/2010/857"⟩, ⟨169, "DU/2005/938"⟩, ⟨169, "DU/2005/939"⟩, ⟨190, "DU/2023/1972"⟩, ⟨190, "DU/1994/535"⟩, ⟨200, "DU/1997/740"⟩, ⟨235, "DU/2023/1617"⟩, ⟨235, "DU/2023/1831"⟩, ⟨235, "DU/2023/1972"⟩, ⟨235, "DU/1997/152"⟩, ⟨245, "DU/2023/1429"⟩, ⟨245, "DU/2023/1672"⟩, ⟨245, "DU/1998/1118"⟩, ⟨302, "DU/2022/437"⟩, ⟨302, "DU/1997/593"⟩, ⟨316, "DU/2023/1667"⟩, ⟨316, "DU/2002/1679"⟩, ⟨358, "DU/2023/289"⟩, ⟨358, "DU/2023/535"⟩, ⟨358, "DU/2023/1606"⟩, ⟨358, "DU/2005/1493"⟩, ⟨360, "DU/1990/179"⟩, ⟨361, "DU/2023/1860"⟩, ⟨361, "DU/2001/1353"⟩, ⟨362, "DU/2005/1493"⟩, ⟨379, "DU/2005/1493"⟩, ⟨561, "DU/2023/1743"⟩, ⟨561, "DU/2019/1214"⟩, ⟨563, "DU/2002/1007"⟩, ⟨572, "DU/2023/803"⟩, ⟨572, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2516"⟩, ⟨20, "DU/2023/294"⟩, ⟨145, "DU/2023/2048"⟩, ⟨190, "DU/2022/2123"⟩, ⟨200, "DU/2021/1995"⟩, ⟨235, "DU/2023/1516"⟩, ⟨245, "DU/2023/1251"⟩, ⟨316, "DU/2020/2207"⟩, ⟨358, "DU/2021/1249"⟩, ⟨360, "DU/2024/145"⟩, ⟨361, "DU/2023/1266"⟩, ⟨572, "DU/2023/775"⟩, ⟨607, "DU/1961/43"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_549

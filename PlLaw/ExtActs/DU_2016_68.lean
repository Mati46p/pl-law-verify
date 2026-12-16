import PlLaw.Ext

/-! DU/2016/68: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_68
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1595" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1685" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2025" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2283" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/246" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/2745" => .obowiazujacy
  | "DU/2022/660" => .uchylony
  | "DU/2022/924" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/46" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2745"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/68"⟩, ⟨1, "DU/2022/2745"⟩, ⟨8, "DU/2022/2339"⟩, ⟨8, "DU/2022/2640"⟩, ⟨8, "DU/2022/2707"⟩, ⟨8, "DU/2023/180"⟩, ⟨8, "DU/1997/939"⟩, ⟨9, "DU/1997/939"⟩, ⟨10, "DU/1997/939"⟩, ⟨11, "DU/2012/855"⟩, ⟨12, "DU/2022/2640"⟩, ⟨12, "DU/2015/1844"⟩, ⟨13, "DU/2015/1844"⟩, ⟨14, "DU/2015/1844"⟩, ⟨15, "DU/2015/1844"⟩, ⟨16, "DU/2022/2339"⟩, ⟨16, "DU/2011/715"⟩, ⟨19, "DU/2023/295"⟩, ⟨19, "DU/1994/591"⟩, ⟨20, "DU/1994/591"⟩, ⟨21, "DU/1994/591"⟩, ⟨22, "DU/1997/939"⟩, ⟨23, "DU/2000/1252"⟩, ⟨24, "DU/2012/855"⟩, ⟨25, "DU/1997/939"⟩, ⟨26, "DU/2022/2025"⟩, ⟨26, "DU/1997/938"⟩, ⟨28, "DU/2009/1240"⟩, ⟨30, "DU/2009/1240"⟩, ⟨31, "DU/2022/1488"⟩, ⟨31, "DU/2022/1933"⟩, ⟨31, "DU/2022/2185"⟩, ⟨31, "DU/2022/2640"⟩, ⟨31, "DU/2023/180"⟩, ⟨31, "DU/2005/1538"⟩, ⟨32, "DU/2005/1538"⟩, ⟨33, "DU/2018/2215"⟩, ⟨35, "DU/2016/996"⟩, ⟨36, "DU/2016/996"⟩, ⟨51, "DU/1997/939"⟩, ⟨54, "DU/2006/1119"⟩, ⟨55, "DU/2012/855"⟩, ⟨57, "DU/1997/939"⟩, ⟨58, "DU/2012/855"⟩, ⟨59, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1685"⟩, ⟨8, "DU/2022/2324"⟩, ⟨11, "DU/2022/924"⟩, ⟨12, "DU/2022/2283"⟩, ⟨16, "DU/2022/246"⟩, ⟨19, "DU/2023/120"⟩, ⟨23, "DU/2022/1595"⟩, ⟨28, "DU/2022/1634"⟩, ⟨31, "DU/2022/1500"⟩, ⟨33, "DU/2023/46"⟩, ⟨35, "DU/2022/2253"⟩, ⟨54, "DU/2022/660"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_68

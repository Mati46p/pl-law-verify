import PlLaw.Ext

/-! DU/2019/1818: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1818
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2011/887"⟩, ⟨23, "DU/2005/1493"⟩, ⟨24, "DU/2004/593"⟩, ⟨25, "DU/2004/2135"⟩, ⟨26, "DU/1994/535"⟩, ⟨27, "DU/2015/1916"⟩, ⟨28, "DU/1982/230"⟩, ⟨29, "DU/2005/1485"⟩, ⟨30, "DU/1997/776"⟩, ⟨31, "DU/2017/59"⟩, ⟨31, "DU/2025/620"⟩, ⟨32, "DU/2003/1143"⟩, ⟨33, "DU/1991/493"⟩, ⟨34, "DU/2010/857"⟩, ⟨35, "DU/2015/1777"⟩, ⟨36, "DU/2011/235"⟩, ⟨37, "DU/2014/1863"⟩, ⟨86, "DU/2003/873"⟩, ⟨88, "DU/2011/654"⟩, ⟨104, "DU/1974/141"⟩, ⟨105, "DU/1974/141"⟩, ⟨129, "DU/2003/873"⟩, ⟨138, "DU/2003/873"⟩, ⟨144, "DU/2004/593"⟩, ⟨163, "DU/2003/873"⟩, ⟨177, "DU/2004/593"⟩, ⟨202, "DU/2004/593"⟩, ⟨204, "DU/2004/593"⟩, ⟨206, "DU/2004/593"⟩, ⟨208, "DU/2004/593"⟩, ⟨220, "DU/2003/873"⟩, ⟨242, "DU/2004/593"⟩, ⟨310, "DU/1960/168"⟩, ⟨343, "DU/2025/620"⟩, ⟨344, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1818

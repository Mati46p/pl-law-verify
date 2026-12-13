import PlLaw.Ext

/-! DU/2021/2430: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2430
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1300" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1255" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1842" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2270" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/877" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2015/693"⟩, ⟨8, "DU/2015/693"⟩, ⟨18, "DU/1991/350"⟩, ⟨19, "DU/2001/734"⟩, ⟨20, "DU/2004/593"⟩, ⟨21, "DU/2021/1621"⟩, ⟨21, "DU/2003/1268"⟩, ⟨22, "DU/2021/1162"⟩, ⟨22, "DU/2021/1981"⟩, ⟨22, "DU/2021/2105"⟩, ⟨22, "DU/2003/2255"⟩, ⟨22, "DU/2007/1378"⟩, ⟨23, "DU/2019/1622"⟩, ⟨25, "DU/2021/1491"⟩, ⟨25, "DU/2021/2052"⟩, ⟨25, "DU/1960/168"⟩, ⟨28, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2021/1255"⟩, ⟨18, "DU/2021/1128"⟩, ⟨19, "DU/2021/2021"⟩, ⟨20, "DU/2021/2268"⟩, ⟨20, "DU/2021/2270"⟩, ⟨21, "DU/2020/1300"⟩, ⟨22, "DU/2020/111"⟩, ⟨22, "DU/2021/2270"⟩, ⟨22, "DU/2021/877"⟩, ⟨23, "DU/2021/1842"⟩, ⟨25, "DU/2021/735"⟩, ⟨28, "DU/2021/1128"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2430

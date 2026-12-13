import PlLaw.Ext

/-! DU/2022/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2020/1057" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1993" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/439" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/615" => .uchylony
  | "DU/2022/646" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨12, "DU/1999/636"⟩, ⟨103, "DU/1992/86"⟩, ⟨104, "DU/1997/926"⟩, ⟨107, "DU/2022/1079"⟩, ⟨107, "DU/2022/1115"⟩, ⟨107, "DU/1998/887"⟩, ⟨119, "DU/2021/2105"⟩, ⟨119, "DU/2021/2427"⟩, ⟨119, "DU/1998/930"⟩, ⟨131, "DU/2021/1621"⟩, ⟨131, "DU/2021/1834"⟩, ⟨131, "DU/2022/655"⟩, ⟨131, "DU/1999/636"⟩, ⟨132, "DU/2003/873"⟩, ⟨133, "DU/2021/1901"⟩, ⟨133, "DU/2021/1927"⟩, ⟨133, "DU/2022/646"⟩, ⟨133, "DU/2022/655"⟩, ⟨133, "DU/2022/1116"⟩, ⟨136, "DU/2003/2255"⟩, ⟨137, "DU/2004/2135"⟩, ⟨172, "DU/2022/583"⟩, ⟨172, "DU/2017/730"⟩, ⟨175, "DU/2021/2054"⟩, ⟨179, "DU/2021/2105"⟩, ⟨179, "DU/2021/2349"⟩, ⟨179, "DU/2021/2427"⟩, ⟨179, "DU/2021/2469"⟩, ⟨277, "DU/2020/568"⟩, ⟨278, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1128"⟩, ⟨103, "DU/2021/1800"⟩, ⟨104, "DU/2021/1540"⟩, ⟨107, "DU/2022/1009"⟩, ⟨119, "DU/2021/1993"⟩, ⟨131, "DU/2021/1133"⟩, ⟨132, "DU/2020/1057"⟩, ⟨133, "DU/2021/1672"⟩, ⟨133, "DU/2003/1966"⟩, ⟨136, "DU/2022/615"⟩, ⟨137, "DU/2021/1285"⟩, ⟨172, "DU/2022/439"⟩, ⟨278, "DU/2021/305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1265

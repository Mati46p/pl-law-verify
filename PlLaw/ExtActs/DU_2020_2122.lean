import PlLaw.Ext

/-! DU/2020/2122: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2122
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/19" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1492"⟩, ⟨0, "DU/2020/1565"⟩, ⟨0, "DU/1992/86"⟩, ⟨18, "DU/2020/1291"⟩, ⟨18, "DU/2020/1428"⟩, ⟨18, "DU/2020/1492"⟩, ⟨18, "DU/2020/1565"⟩, ⟨18, "DU/1991/350"⟩, ⟨21, "DU/2019/1495"⟩, ⟨21, "DU/2019/1571"⟩, ⟨21, "DU/2019/1655"⟩, ⟨21, "DU/2019/1680"⟩, ⟨21, "DU/2020/568"⟩, ⟨21, "DU/1994/591"⟩, ⟨22, "DU/2020/1423"⟩, ⟨22, "DU/1997/926"⟩, ⟨28, "DU/2020/568"⟩, ⟨28, "DU/2020/695"⟩, ⟨28, "DU/2020/1106"⟩, ⟨28, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1406"⟩, ⟨18, "DU/2020/1426"⟩, ⟨21, "DU/2019/351"⟩, ⟨22, "DU/2020/1325"⟩, ⟨28, "DU/2020/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2122

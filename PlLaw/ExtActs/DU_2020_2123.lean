import PlLaw.Ext

/-! DU/2020/2123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1084" => .uchylony
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/1443" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1905" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1291"⟩, ⟨0, "DU/2020/1428"⟩, ⟨0, "DU/2020/1492"⟩, ⟨0, "DU/2020/1565"⟩, ⟨0, "DU/2020/2122"⟩, ⟨0, "DU/1991/350"⟩, ⟨65, "DU/2020/1492"⟩, ⟨65, "DU/2020/1565"⟩, ⟨65, "DU/2020/2122"⟩, ⟨65, "DU/1992/86"⟩, ⟨135, "DU/1998/930"⟩, ⟨158, "DU/2020/374"⟩, ⟨169, "DU/1994/591"⟩, ⟨170, "DU/2020/1423"⟩, ⟨170, "DU/2020/2122"⟩, ⟨170, "DU/1997/926"⟩, ⟨171, "DU/2006/1353"⟩, ⟨177, "DU/2016/1206"⟩, ⟨183, "DU/2019/1655"⟩, ⟨183, "DU/2019/2020"⟩, ⟨183, "DU/2019/2217"⟩, ⟨183, "DU/2020/288"⟩, ⟨186, "DU/2020/2112"⟩, ⟨186, "DU/2020/2113"⟩, ⟨186, "DU/2020/374"⟩, ⟨187, "DU/2020/1106"⟩, ⟨188, "DU/2020/1065"⟩, ⟨220, "DU/2020/1423"⟩, ⟨220, "DU/2020/2122"⟩, ⟨220, "DU/1997/926"⟩, ⟨222, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1426"⟩, ⟨65, "DU/2020/1406"⟩, ⟨135, "DU/2020/1905"⟩, ⟨169, "DU/2019/351"⟩, ⟨170, "DU/2020/1325"⟩, ⟨171, "DU/2020/1443"⟩, ⟨177, "DU/2020/1084"⟩, ⟨186, "DU/2020/1842"⟩, ⟨220, "DU/2020/1325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2123

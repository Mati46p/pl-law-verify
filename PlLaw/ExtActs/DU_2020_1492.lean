import PlLaw.Ext

/-! DU/2020/1492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2070" => .obowiazujacy
  | "DU/2019/2277" => .uchylony
  | "DU/2019/2365" => .uchylony
  | "DU/2019/847" => .uchylony
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/322" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨3, "DU/1982/230"⟩, ⟨10, "DU/2020/1291"⟩, ⟨10, "DU/2020/1428"⟩, ⟨10, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨12, "DU/2004/2135"⟩, ⟨18, "DU/2019/1495"⟩, ⟨18, "DU/2020/284"⟩, ⟨18, "DU/2009/1540"⟩, ⟨21, "DU/2020/322"⟩, ⟨21, "DU/2015/1916"⟩, ⟨25, "DU/2019/2019"⟩, ⟨25, "DU/2020/288"⟩, ⟨26, "DU/2019/2070"⟩, ⟨26, "DU/2020/288"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1427"⟩, ⟨3, "DU/2019/2277"⟩, ⟨10, "DU/2020/1426"⟩, ⟨11, "DU/2020/1406"⟩, ⟨12, "DU/2020/1398"⟩, ⟨18, "DU/2019/847"⟩, ⟨21, "DU/2019/2365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1492

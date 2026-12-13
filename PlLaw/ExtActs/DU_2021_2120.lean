import PlLaw.Ext

/-! DU/2021/2120: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2120
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/1977" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2069" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/523" => .uchylony
  | "DU/2021/711" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨26, "DU/2020/1492"⟩, ⟨33, "DU/2001/1381"⟩, ⟨34, "DU/2008/1570"⟩, ⟨37, "DU/2021/1773"⟩, ⟨37, "DU/2011/654"⟩, ⟨38, "DU/2021/1292"⟩, ⟨38, "DU/2021/1559"⟩, ⟨38, "DU/2021/2054"⟩, ⟨38, "DU/2011/696"⟩, ⟨39, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1285"⟩, ⟨33, "DU/2021/1977"⟩, ⟨34, "DU/2021/2069"⟩, ⟨37, "DU/2021/711"⟩, ⟨38, "DU/2021/523"⟩, ⟨39, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2120

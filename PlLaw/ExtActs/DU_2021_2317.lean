import PlLaw.Ext

/-! DU/2021/2317: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2317
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1001" => .uchylony
  | "DU/2013/403" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2020/2139" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1100" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2021/424" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2120"⟩, ⟨0, "DU/2021/2133"⟩, ⟨0, "DU/2021/2262"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2020/374"⟩, ⟨51, "DU/2021/1162"⟩, ⟨51, "DU/2021/1621"⟩, ⟨54, "DU/2013/403"⟩, ⟨58, "DU/2021/1641"⟩, ⟨58, "DU/2017/2361"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2095"⟩, ⟨51, "DU/2021/1100"⟩, ⟨51, "DU/2021/2270"⟩, ⟨51, "DU/2004/1001"⟩, ⟨54, "DU/2021/424"⟩, ⟨58, "DU/2020/2139"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2317

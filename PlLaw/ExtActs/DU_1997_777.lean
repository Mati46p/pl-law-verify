import PlLaw.Ext

/-! DU/1997/777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1543" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1520" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/127" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/200" => .uchylony
  | "DU/2023/343" => .uchylony
  | "DU/2023/437" => .obowiazujacy
  | "DU/2023/818" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1053"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/777"⟩, ⟨1, "DU/2023/1053"⟩, ⟨22, "DU/2023/437"⟩, ⟨22, "DU/1981/122"⟩, ⟨23, "DU/2015/1543"⟩, ⟨23, "DU/1981/123"⟩, ⟨25, "DU/2016/2259"⟩, ⟨26, "DU/2023/825"⟩, ⟨26, "DU/1996/561"⟩, ⟨26, "DU/2003/535"⟩, ⟨33, "DU/2023/1273"⟩, ⟨33, "DU/2009/1240"⟩, ⟨52, "DU/2022/2600"⟩, ⟨52, "DU/2023/818"⟩, ⟨52, "DU/1997/557"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/200"⟩, ⟨25, "DU/2023/973"⟩, ⟨26, "DU/2023/343"⟩, ⟨26, "DU/2022/1520"⟩, ⟨33, "DU/2023/1270"⟩, ⟨52, "DU/2023/127"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_777

import PlLaw.Ext

/-! DU/2022/501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/2070" => .uchylony
  | "DU/2021/2439" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/576" => .uchylony
  | "DU/2022/1087" => .obowiazujacy
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/501" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/501"⟩, ⟨0, "DU/2022/689"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2022/501"⟩, ⟨3, "DU/2022/689"⟩, ⟨7, "DU/2022/501"⟩, ⟨21, "DU/2022/974"⟩, ⟨21, "DU/2022/1137"⟩, ⟨21, "DU/2004/535"⟩, ⟨38, "DU/2021/2447"⟩, ⟨38, "DU/2022/830"⟩, ⟨38, "DU/2022/872"⟩, ⟨38, "DU/1997/939"⟩, ⟨42, "DU/2004/535"⟩, ⟨95, "DU/1966/151"⟩, ⟨117, "DU/2022/1087"⟩, ⟨117, "DU/2005/565"⟩, ⟨155, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2021/576"⟩, ⟨7, "DU/2004/1800"⟩, ⟨21, "DU/2022/931"⟩, ⟨38, "DU/2021/2439"⟩, ⟨61, "DU/2022/896"⟩, ⟨95, "DU/2022/479"⟩, ⟨117, "DU/2021/2070"⟩, ⟨140, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_501

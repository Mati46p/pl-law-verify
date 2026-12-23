import PlLaw.Ext

/-! DU/2020/2419: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2419
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2017/933" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2020/106" => .uchylony
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/1065"⟩, ⟨0, "DU/2020/1106"⟩, ⟨0, "DU/2020/1747"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2004/535"⟩, ⟨46, "DU/1964/93"⟩, ⟨96, "DU/2020/2320"⟩, ⟨96, "DU/1997/939"⟩, ⟨101, "DU/2020/1747"⟩, ⟨101, "DU/2020/2320"⟩, ⟨101, "DU/2009/11"⟩, ⟨102, "DU/2017/933"⟩, ⟨102, "DU/2018/149"⟩, ⟨104, "DU/2020/1423"⟩, ⟨104, "DU/2020/2122"⟩, ⟨104, "DU/2020/2123"⟩, ⟨104, "DU/2020/2320"⟩, ⟨104, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/106"⟩, ⟨96, "DU/2020/1896"⟩, ⟨101, "DU/2020/722"⟩, ⟨104, "DU/2020/1325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2419

import PlLaw.Ext

/-! DU/2023/818: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_818
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | "DU/2023/127" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/654" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1855"⟩, ⟨0, "DU/2022/2582"⟩, ⟨0, "DU/2022/2600"⟩, ⟨0, "DU/2023/289"⟩, ⟨0, "DU/2023/535"⟩, ⟨0, "DU/1997/555"⟩, ⟨13, "DU/2022/1726"⟩, ⟨13, "DU/2022/1855"⟩, ⟨13, "DU/2022/2339"⟩, ⟨13, "DU/2022/2600"⟩, ⟨13, "DU/2023/289"⟩, ⟨13, "DU/1997/553"⟩, ⟨19, "DU/2022/2600"⟩, ⟨19, "DU/1997/557"⟩, ⟨20, "DU/1999/930"⟩, ⟨21, "DU/2022/1700"⟩, ⟨21, "DU/2022/2140"⟩, ⟨21, "DU/2023/403"⟩, ⟨21, "DU/2023/535"⟩, ⟨21, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1375"⟩, ⟨13, "DU/2022/1138"⟩, ⟨19, "DU/2023/127"⟩, ⟨20, "DU/2023/654"⟩, ⟨21, "DU/2022/447"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_818

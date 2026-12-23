import PlLaw.Ext

/-! DU/2024/1248: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1248
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1266" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/807" => .uchylony
  | "DU/2023/818" => .obowiazujacy
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/145" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/37" => .uchylony
  | "DU/2024/383" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | "DU/2024/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/1990/179"⟩, ⟨10, "DU/2024/1089"⟩, ⟨10, "DU/2024/1222"⟩, ⟨10, "DU/1990/462"⟩, ⟨18, "DU/2024/1222"⟩, ⟨18, "DU/1997/555"⟩, ⟨28, "DU/1999/1063"⟩, ⟨29, "DU/2023/1860"⟩, ⟨29, "DU/2024/1222"⟩, ⟨29, "DU/2001/1353"⟩, ⟨30, "DU/2013/628"⟩, ⟨38, "DU/2016/904"⟩, ⟨43, "DU/2024/834"⟩, ⟨43, "DU/2024/1089"⟩, ⟨43, "DU/2024/1222"⟩, ⟨43, "DU/2022/655"⟩, ⟨61, "DU/2023/289"⟩, ⟨61, "DU/2023/535"⟩, ⟨62, "DU/2023/818"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/145"⟩, ⟨0, "DU/2024/1006"⟩, ⟨10, "DU/2024/915"⟩, ⟨18, "DU/2024/37"⟩, ⟨28, "DU/2023/807"⟩, ⟨29, "DU/2023/1266"⟩, ⟨30, "DU/2024/383"⟩, ⟨38, "DU/2024/92"⟩, ⟨43, "DU/2024/248"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1248

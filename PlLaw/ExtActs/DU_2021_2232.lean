import PlLaw.Ext

/-! DU/2021/2232: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2232
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2345" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1630" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2141" => .obowiazujacy
  | "DU/2021/442" => .uchylony
  | "DU/2021/478" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/790" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/619"⟩, ⟨0, "DU/2021/1630"⟩, ⟨0, "DU/2021/2141"⟩, ⟨0, "DU/2018/1668"⟩, ⟨18, "DU/1991/350"⟩, ⟨19, "DU/2021/1559"⟩, ⟨19, "DU/1997/152"⟩, ⟨32, "DU/2021/1535"⟩, ⟨32, "DU/2021/2133"⟩, ⟨32, "DU/1997/484"⟩, ⟨33, "DU/2004/2135"⟩, ⟨34, "DU/2018/1669"⟩, ⟨37, "DU/2020/1291"⟩, ⟨37, "DU/2020/1493"⟩, ⟨37, "DU/2020/2112"⟩, ⟨37, "DU/2020/2345"⟩, ⟨37, "DU/2020/2401"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/478"⟩, ⟨18, "DU/2021/1128"⟩, ⟨19, "DU/2021/790"⟩, ⟨32, "DU/2021/442"⟩, ⟨33, "DU/2021/1285"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2232

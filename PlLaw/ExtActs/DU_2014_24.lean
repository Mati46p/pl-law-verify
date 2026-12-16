import PlLaw.Ext

/-! DU/2014/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2015/396" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/685" => .uchylony
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1638" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1882" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/633" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/974"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/24"⟩, ⟨1, "DU/2022/974"⟩, ⟨10, "DU/1964/296"⟩, ⟨13, "DU/2015/396"⟩, ⟨17, "DU/2022/655"⟩, ⟨17, "DU/2022/974"⟩, ⟨17, "DU/2022/1079"⟩, ⟨17, "DU/2011/654"⟩, ⟨21, "DU/2011/654"⟩, ⟨24, "DU/1997/740"⟩, ⟨30, "DU/2021/1728"⟩, ⟨30, "DU/2021/2448"⟩, ⟨30, "DU/2022/655"⟩, ⟨30, "DU/2022/1115"⟩, ⟨30, "DU/2010/523"⟩, ⟨76, "DU/2021/2333"⟩, ⟨76, "DU/2021/2447"⟩, ⟨76, "DU/2021/2448"⟩, ⟨76, "DU/2022/655"⟩, ⟨76, "DU/2022/1115"⟩, ⟨76, "DU/1990/179"⟩, ⟨104, "DU/1990/179"⟩, ⟨113, "DU/2004/2135"⟩, ⟨121, "DU/2004/2135"⟩, ⟨147, "DU/2022/974"⟩, ⟨147, "DU/1994/535"⟩, ⟨257, "DU/2010/523"⟩, ⟨258, "DU/2010/523"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1638"⟩, ⟨10, "DU/2021/1805"⟩, ⟨17, "DU/2022/633"⟩, ⟨24, "DU/2021/1995"⟩, ⟨30, "DU/2021/1064"⟩, ⟨76, "DU/2021/1882"⟩, ⟨113, "DU/2021/1285"⟩, ⟨147, "DU/2020/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_24

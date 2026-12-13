import PlLaw.Ext

/-! DU/2023/877: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_877
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2020/1706" => .uchylony
  | "DU/2020/1903" => .uchylony
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/1549" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2519" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2625" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2722" => .obowiazujacy
  | "DU/2022/699" => .uchylony
  | "DU/2023/160" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/639"⟩, ⟨41, "DU/1996/622"⟩, ⟨44, "DU/2001/25"⟩, ⟨45, "DU/2022/2687"⟩, ⟨45, "DU/2001/627"⟩, ⟨55, "DU/2009/11"⟩, ⟨56, "DU/2022/1250"⟩, ⟨56, "DU/2022/1726"⟩, ⟨56, "DU/2022/2127"⟩, ⟨56, "DU/2022/2722"⟩, ⟨56, "DU/2023/295"⟩, ⟨56, "DU/2013/21"⟩, ⟨71, "DU/2015/1688"⟩, ⟨83, "DU/2013/888"⟩, ⟨97, "DU/2022/2687"⟩, ⟨97, "DU/2023/295"⟩, ⟨97, "DU/2023/412"⟩, ⟨97, "DU/2017/1566"⟩, ⟨100, "DU/2022/1549"⟩, ⟨103, "DU/2022/1967"⟩, ⟨106, "DU/2022/2236"⟩, ⟨209, "DU/2013/888"⟩, ⟨194, "DU/2013/888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1903"⟩, ⟨41, "DU/2022/2519"⟩, ⟨44, "DU/2020/1706"⟩, ⟨45, "DU/2022/2556"⟩, ⟨55, "DU/2022/143"⟩, ⟨56, "DU/2022/699"⟩, ⟨83, "DU/2023/160"⟩, ⟨97, "DU/2022/2625"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_877

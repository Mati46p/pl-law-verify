import PlLaw.Ext

/-! DU/2023/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2157" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/311" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/813" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/296" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/511" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨141, "DU/1964/296"⟩, ⟨148, "DU/2022/2707"⟩, ⟨148, "DU/2023/180"⟩, ⟨148, "DU/2023/326"⟩, ⟨148, "DU/2023/511"⟩, ⟨148, "DU/1997/926"⟩, ⟨158, "DU/2004/535"⟩, ⟨159, "DU/2013/1289"⟩, ⟨162, "DU/2015/1348"⟩, ⟨163, "DU/2016/1947"⟩, ⟨164, "DU/2019/1532"⟩, ⟨165, "DU/2020/568"⟩, ⟨168, "DU/2022/2687"⟩, ⟨168, "DU/2023/295"⟩, ⟨172, "DU/2007/905"⟩, ⟨228, "DU/2022/311"⟩, ⟨228, "DU/2007/905"⟩, ⟨232, "DU/2020/2112"⟩, ⟨232, "DU/2020/2113"⟩, ⟨232, "DU/2021/159"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/479"⟩, ⟨141, "DU/2021/1805"⟩, ⟨148, "DU/2022/2651"⟩, ⟨158, "DU/2022/931"⟩, ⟨159, "DU/2021/2157"⟩, ⟨163, "DU/2022/813"⟩, ⟨164, "DU/2023/296"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_556

import PlLaw.Ext

/-! DU/2023/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨101, "DU/1997/939"⟩, ⟨159, "DU/1964/296"⟩, ⟨166, "DU/1997/926"⟩, ⟨176, "DU/2004/535"⟩, ⟨177, "DU/2013/1289"⟩, ⟨180, "DU/2015/1348"⟩, ⟨181, "DU/2016/1947"⟩, ⟨182, "DU/2019/1532"⟩, ⟨182, "DU/2022/2687"⟩, ⟨183, "DU/2020/568"⟩, ⟨184, "DU/2015/1223"⟩, ⟨184, "DU/2019/1532"⟩, ⟨186, "DU/2022/2687"⟩, ⟨190, "DU/2007/905"⟩, ⟨249, "DU/2007/905"⟩, ⟨253, "DU/2020/2112"⟩, ⟨261, "DU/1964/296"⟩, ⟨261, "DU/2015/1348"⟩, ⟨261, "DU/2019/1532"⟩, ⟨261, "DU/2022/2687"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_556

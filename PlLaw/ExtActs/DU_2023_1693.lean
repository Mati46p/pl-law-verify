import PlLaw.Ext

/-! DU/2023/1693: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1693
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1054" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/788" => .uchylony
  | "DU/2023/790" => .uchylony
  | "DU/2023/901" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/593"⟩, ⟨47, "DU/2023/1114"⟩, ⟨47, "DU/2023/1463"⟩, ⟨47, "DU/1995/654"⟩, ⟨48, "DU/1997/348"⟩, ⟨49, "DU/2023/1463"⟩, ⟨49, "DU/2006/1844"⟩, ⟨50, "DU/2023/1273"⟩, ⟨50, "DU/2023/1407"⟩, ⟨50, "DU/2023/1429"⟩, ⟨50, "DU/2023/1641"⟩, ⟨50, "DU/2009/1240"⟩, ⟨51, "DU/2023/1688"⟩, ⟨51, "DU/2017/1529"⟩, ⟨52, "DU/2022/1967"⟩, ⟨53, "DU/2022/2243"⟩, ⟨53, "DU/2022/2687"⟩, ⟨53, "DU/2023/295"⟩, ⟨53, "DU/2023/1113"⟩, ⟨53, "DU/2023/1681"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/901"⟩, ⟨47, "DU/2023/790"⟩, ⟨48, "DU/2022/1385"⟩, ⟨49, "DU/2023/788"⟩, ⟨50, "DU/2023/1270"⟩, ⟨51, "DU/2023/1054"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1693

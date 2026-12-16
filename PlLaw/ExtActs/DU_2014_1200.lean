import PlLaw.Ext

/-! DU/2014/1200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2021/2166" => .uchylony
  | "DU/2021/497" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/2206" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/682" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/1200"⟩, ⟨1, "DU/2022/2206"⟩, ⟨2, "DU/2023/1762"⟩, ⟨4, "DU/2022/2206"⟩, ⟨5, "DU/2023/1762"⟩, ⟨13, "DU/1994/414"⟩, ⟨38, "DU/1994/414"⟩, ⟨40, "DU/1994/414"⟩, ⟨41, "DU/1994/414"⟩, ⟨85, "DU/1994/414"⟩, ⟨144, "DU/2023/1681"⟩, ⟨144, "DU/2016/831"⟩, ⟨198, "DU/2023/1123"⟩, ⟨198, "DU/2023/1234"⟩, ⟨198, "DU/2023/1703"⟩, ⟨198, "DU/2005/565"⟩, ⟨252, "DU/1983/173"⟩, ⟨296, "DU/2023/1963"⟩, ⟨296, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/497"⟩, ⟨13, "DU/2023/682"⟩, ⟨144, "DU/2021/2166"⟩, ⟨198, "DU/2023/57"⟩, ⟨252, "DU/2020/164"⟩, ⟨296, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1200

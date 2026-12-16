import PlLaw.Ext

/-! DU/2018/1735: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1735
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2018/1735" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2024/104" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1557" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/273" => .uchylony
  | "DU/2024/288" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/1735"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2018/1735"⟩, ⟨3, "DU/2024/834"⟩, ⟨25, "DU/2011/1092"⟩, ⟨49, "DU/2005/114"⟩, ⟨50, "DU/2024/834"⟩, ⟨50, "DU/2006/1592"⟩, ⟨51, "DU/2006/1592"⟩, ⟨54, "DU/2024/878"⟩, ⟨54, "DU/2024/1222"⟩, ⟨54, "DU/1974/141"⟩, ⟨55, "DU/2019/2136"⟩, ⟨55, "DU/2000/306"⟩, ⟨98, "DU/1974/141"⟩, ⟨102, "DU/2005/565"⟩, ⟨122, "DU/2024/1572"⟩, ⟨122, "DU/2009/1240"⟩, ⟨140, "DU/2024/288"⟩, ⟨140, "DU/1994/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2020/224"⟩, ⟨49, "DU/2024/104"⟩, ⟨50, "DU/2024/273"⟩, ⟨54, "DU/2023/1465"⟩, ⟨102, "DU/2024/1557"⟩, ⟨122, "DU/2024/1530"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1735

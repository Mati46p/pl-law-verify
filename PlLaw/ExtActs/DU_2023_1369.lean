import PlLaw.Ext

/-! DU/2023/1369: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1369
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/854" => .uchylony
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/152" => .uchylony
  | "DU/2024/1557" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1646" => .uchylony
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1721" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/573" => .obowiazujacy
  | "DU/2024/737" => .uchylony
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/986" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1369"⟩, ⟨0, "DU/2024/1473"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2023/1369"⟩, ⟨3, "DU/2024/1473"⟩, ⟨17, "DU/2024/854"⟩, ⟨17, "DU/2024/1562"⟩, ⟨17, "DU/2024/1635"⟩, ⟨17, "DU/2017/59"⟩, ⟨18, "DU/2017/59"⟩, ⟨19, "DU/2017/59"⟩, ⟨45, "DU/1982/19"⟩, ⟨55, "DU/2024/858"⟩, ⟨55, "DU/2024/1572"⟩, ⟨55, "DU/2011/814"⟩, ⟨66, "DU/1982/19"⟩, ⟨68, "DU/1991/234"⟩, ⟨80, "DU/2024/852"⟩, ⟨80, "DU/2024/1473"⟩, ⟨80, "DU/2024/1721"⟩, ⟨80, "DU/2004/535"⟩, ⟨88, "DU/2024/1685"⟩, ⟨88, "DU/1997/939"⟩, ⟨93, "DU/2004/535"⟩, ⟨108, "DU/2024/1717"⟩, ⟨108, "DU/2005/565"⟩, ⟨121, "DU/1982/19"⟩, ⟨123, "DU/2024/573"⟩, ⟨123, "DU/2015/1688"⟩, ⟨127, "DU/2024/1222"⟩, ⟨127, "DU/2018/646"⟩, ⟨128, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2024/737"⟩, ⟨45, "DU/2024/986"⟩, ⟨55, "DU/2024/152"⟩, ⟨68, "DU/2022/854"⟩, ⟨80, "DU/2024/361"⟩, ⟨88, "DU/2024/1646"⟩, ⟨108, "DU/2024/1557"⟩, ⟨127, "DU/2024/236"⟩, ⟨128, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1369

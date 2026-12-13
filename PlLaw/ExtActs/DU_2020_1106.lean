import PlLaw.Ext

/-! DU/2020/1106: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1106
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2020/106" => .uchylony
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/19" => .uchylony
  | "DU/2020/343" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/505" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/86"⟩, ⟨6, "DU/2020/568"⟩, ⟨6, "DU/2020/1065"⟩, ⟨6, "DU/2004/535"⟩, ⟨36, "DU/2017/648"⟩, ⟨39, "DU/1991/350"⟩, ⟨44, "DU/1997/926"⟩, ⟨68, "DU/2020/568"⟩, ⟨68, "DU/2020/695"⟩, ⟨68, "DU/1999/930"⟩, ⟨71, "DU/2020/568"⟩, ⟨71, "DU/2020/695"⟩, ⟨71, "DU/2020/1087"⟩, ⟨71, "DU/2016/1947"⟩, ⟨74, "DU/2020/374"⟩, ⟨74, "DU/2020/567"⟩, ⟨74, "DU/2020/568"⟩, ⟨74, "DU/2020/695"⟩, ⟨74, "DU/2020/875"⟩, ⟨74, "DU/2020/1086"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/865"⟩, ⟨6, "DU/2020/106"⟩, ⟨36, "DU/2020/343"⟩, ⟨39, "DU/2019/1387"⟩, ⟨44, "DU/2019/900"⟩, ⟨68, "DU/2020/19"⟩, ⟨71, "DU/2020/505"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1106

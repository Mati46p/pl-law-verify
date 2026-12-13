import PlLaw.Ext

/-! DU/2020/1065: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1065
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2500" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1482" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2019/2473" => .obowiazujacy
  | "DU/2019/43" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2020/106" => .uchylony
  | "DU/2020/179" => .obowiazujacy
  | "DU/2020/266" => .uchylony
  | "DU/2020/278" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/85" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨15, "DU/1992/86"⟩, ⟨23, "DU/2019/1495"⟩, ⟨23, "DU/2019/1649"⟩, ⟨23, "DU/2019/2200"⟩, ⟨23, "DU/2020/179"⟩, ⟨23, "DU/2020/568"⟩, ⟨23, "DU/1998/930"⟩, ⟨46, "DU/1997/926"⟩, ⟨52, "DU/2020/568"⟩, ⟨52, "DU/2004/535"⟩, ⟨53, "DU/2019/1622"⟩, ⟨53, "DU/2019/1818"⟩, ⟨53, "DU/2019/2473"⟩, ⟨54, "DU/2018/2193"⟩, ⟨54, "DU/2018/2500"⟩, ⟨85, "DU/2020/374"⟩, ⟨85, "DU/2020/695"⟩, ⟨85, "DU/2020/875"⟩, ⟨85, "DU/2020/321"⟩, ⟨85, "DU/2020/568"⟩, ⟨85, "DU/2018/1668"⟩, ⟨85, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1387"⟩, ⟨15, "DU/2019/865"⟩, ⟨23, "DU/2019/43"⟩, ⟨46, "DU/2019/900"⟩, ⟨52, "DU/2020/106"⟩, ⟨53, "DU/2019/1482"⟩, ⟨53, "DU/2020/278"⟩, ⟨53, "DU/2004/1001"⟩, ⟨85, "DU/2020/85"⟩, ⟨85, "DU/2020/266"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1065

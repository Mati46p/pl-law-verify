import PlLaw.Ext

/-! DU/2020/1422: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1422
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1491" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1180" => .obowiazujacy
  | "DU/2020/1252" => .uchylony
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/895" => .uchylony
  | "DU/2020/994" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2019/1495"⟩, ⟨11, "DU/2020/875"⟩, ⟨11, "DU/1964/93"⟩, ⟨12, "DU/2019/1495"⟩, ⟨12, "DU/2019/1571"⟩, ⟨12, "DU/2019/1655"⟩, ⟨12, "DU/2019/1680"⟩, ⟨12, "DU/2020/568"⟩, ⟨12, "DU/2018/649"⟩, ⟨12, "DU/1994/591"⟩, ⟨13, "DU/2020/1180"⟩, ⟨13, "DU/2015/1844"⟩, ⟨27, "DU/2015/1844"⟩, ⟨40, "DU/2015/1844"⟩, ⟨48, "DU/2020/568"⟩, ⟨48, "DU/2020/695"⟩, ⟨48, "DU/2020/1086"⟩, ⟨48, "DU/2020/1262"⟩, ⟨56, "DU/2017/1491"⟩, ⟨57, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2019/1145"⟩, ⟨12, "DU/2020/1252"⟩, ⟨12, "DU/2019/351"⟩, ⟨13, "DU/2020/895"⟩, ⟨56, "DU/2020/994"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1422

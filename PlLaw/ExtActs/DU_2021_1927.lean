import PlLaw.Ext

/-! DU/2021/1927: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1927
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/2500" => .obowiazujacy
  | "DU/2019/2137" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1277" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1901"⟩, ⟨63, "DU/1966/151"⟩, ⟨65, "DU/2015/1916"⟩, ⟨67, "DU/1982/230"⟩, ⟨68, "DU/1992/86"⟩, ⟨69, "DU/1992/428"⟩, ⟨74, "DU/2021/1236"⟩, ⟨74, "DU/2021/1535"⟩, ⟨74, "DU/2021/1773"⟩, ⟨74, "DU/2009/1240"⟩, ⟨77, "DU/2017/730"⟩, ⟨83, "DU/2018/2500"⟩, ⟨107, "DU/2021/1236"⟩, ⟨107, "DU/2021/1535"⟩, ⟨107, "DU/2021/1773"⟩, ⟨107, "DU/2021/1927"⟩, ⟨107, "DU/2009/1240"⟩, ⟨108, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1672"⟩, ⟨0, "DU/2003/1966"⟩, ⟨63, "DU/2020/1427"⟩, ⟨65, "DU/2003/1966"⟩, ⟨67, "DU/2003/1966"⟩, ⟨68, "DU/2021/1800"⟩, ⟨69, "DU/2019/2137"⟩, ⟨74, "DU/2021/305"⟩, ⟨77, "DU/2021/1277"⟩, ⟨107, "DU/2021/305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1927

import PlLaw.Ext

/-! DU/2023/1598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/2191" => .obowiazujacy
  | "DU/2020/1666" => .uchylony
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2313" => .obowiazujacy
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2022/1691" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1570" => .uchylony
  | "DU/2023/1590" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨88, "DU/2023/295"⟩, ⟨88, "DU/1994/591"⟩, ⟨89, "DU/1997/926"⟩, ⟨95, "DU/2004/622"⟩, ⟨96, "DU/2023/1195"⟩, ⟨96, "DU/2008/1505"⟩, ⟨105, "DU/2009/11"⟩, ⟨113, "DU/2016/1947"⟩, ⟨124, "DU/2018/2191"⟩, ⟨125, "DU/2021/694"⟩, ⟨125, "DU/2021/1642"⟩, ⟨125, "DU/2021/2313"⟩, ⟨125, "DU/2021/2427"⟩, ⟨125, "DU/2022/2707"⟩, ⟨128, "DU/2021/2105"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1570"⟩, ⟨88, "DU/2023/120"⟩, ⟨89, "DU/2022/2651"⟩, ⟨95, "DU/2023/1590"⟩, ⟨96, "DU/2022/1691"⟩, ⟨105, "DU/2023/1542"⟩, ⟨113, "DU/2023/615"⟩, ⟨124, "DU/2020/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1598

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
  | "DU/2018/723" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨13, "DU/2016/1947"⟩, ⟨102, "DU/1994/591"⟩, ⟨102, "DU/2004/535"⟩, ⟨103, "DU/1997/926"⟩, ⟨106, "DU/2018/723"⟩, ⟨107, "DU/2004/535"⟩, ⟨108, "DU/2004/535"⟩, ⟨109, "DU/2004/622"⟩, ⟨110, "DU/2008/1505"⟩, ⟨119, "DU/2009/11"⟩, ⟨127, "DU/2016/1947"⟩, ⟨138, "DU/2018/2191"⟩, ⟨139, "DU/2021/694"⟩, ⟨142, "DU/2021/2105"⟩, ⟨189, "DU/1994/591"⟩, ⟨189, "DU/2009/11"⟩, ⟨189, "DU/2021/694"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1598

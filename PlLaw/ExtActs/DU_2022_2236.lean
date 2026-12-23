import PlLaw.Ext

/-! DU/2022/2236: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2236
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2018/646"⟩, ⟨10, "DU/2007/905"⟩, ⟨14, "DU/2004/535"⟩, ⟨26, "DU/2013/403"⟩, ⟨35, "DU/2009/11"⟩, ⟨50, "DU/2022/1967"⟩, ⟨54, "DU/1997/43"⟩, ⟨55, "DU/1990/95"⟩, ⟨57, "DU/2009/11"⟩, ⟨58, "DU/2022/835"⟩, ⟨62, "DU/2019/2019"⟩, ⟨68, "DU/2019/2019"⟩, ⟨71, "DU/1997/553"⟩, ⟨72, "DU/2000/1037"⟩, ⟨74, "DU/2022/1692"⟩, ⟨93, "DU/1997/553"⟩, ⟨95, "DU/2002/1204"⟩, ⟨97, "DU/2023/1234"⟩, ⟨98, "DU/2023/1234"⟩, ⟨100, "DU/2022/1692"⟩, ⟨101, "DU/2022/1692"⟩, ⟨101, "DU/2008/1459"⟩, ⟨102, "DU/2010/1427"⟩, ⟨103, "DU/2019/1818"⟩, ⟨105, "DU/2022/1692"⟩, ⟨109, "DU/1997/553"⟩, ⟨114, "DU/2022/1692"⟩, ⟨115, "DU/2022/1692"⟩, ⟨116, "DU/2022/1692"⟩, ⟨116, "DU/2008/1459"⟩, ⟨117, "DU/2022/1692"⟩, ⟨119, "DU/2019/1818"⟩, ⟨147, "DU/1994/591"⟩, ⟨150, "DU/1992/86"⟩, ⟨150, "DU/1991/350"⟩, ⟨170, "DU/1997/553"⟩, ⟨183, "DU/2003/535"⟩, ⟨185, "DU/2017/1089"⟩, ⟨189, "DU/1992/86"⟩, ⟨200, "DU/1960/168"⟩, ⟨202, "DU/2020/568"⟩, ⟨211, "DU/1992/86"⟩, ⟨216, "DU/2007/905"⟩, ⟨219, "DU/2009/11"⟩, ⟨230, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2236

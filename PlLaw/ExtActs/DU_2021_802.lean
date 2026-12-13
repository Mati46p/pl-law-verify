import PlLaw.Ext

/-! DU/2021/802: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_802
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/510" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1382" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/170" => .uchylony
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2094" => .uchylony
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/462" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/41" => .obowiazujacy
  | "DU/2021/422" => .uchylony
  | "DU/2021/464" => .obowiazujacy
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/717" => .uchylony
  | "DU/2021/72" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/622"⟩, ⟨24, "DU/2020/1492"⟩, ⟨24, "DU/2020/2320"⟩, ⟨24, "DU/2021/11"⟩, ⟨24, "DU/2021/41"⟩, ⟨24, "DU/1966/151"⟩, ⟨25, "DU/1994/627"⟩, ⟨36, "DU/1995/702"⟩, ⟨41, "DU/1997/926"⟩, ⟨46, "DU/2020/1378"⟩, ⟨46, "DU/2020/1565"⟩, ⟨46, "DU/2020/2127"⟩, ⟨46, "DU/2020/2338"⟩, ⟨46, "DU/2001/627"⟩, ⟨51, "DU/2021/694"⟩, ⟨51, "DU/2004/535"⟩, ⟨73, "DU/2019/1123"⟩, ⟨73, "DU/2020/462"⟩, ⟨73, "DU/2020/1747"⟩, ⟨73, "DU/2006/61"⟩, ⟨74, "DU/2009/11"⟩, ⟨85, "DU/2009/1540"⟩, ⟨97, "DU/1997/926"⟩, ⟨103, "DU/2016/1947"⟩, ⟨106, "DU/2021/464"⟩, ⟨106, "DU/2021/694"⟩, ⟨106, "DU/2016/1947"⟩, ⟨109, "DU/2019/1123"⟩, ⟨115, "DU/2020/2320"⟩, ⟨115, "DU/2021/72"⟩, ⟨124, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1382"⟩, ⟨24, "DU/2020/1427"⟩, ⟨25, "DU/2020/2268"⟩, ⟨36, "DU/2020/170"⟩, ⟨41, "DU/2020/1325"⟩, ⟨46, "DU/2020/1219"⟩, ⟨51, "DU/2021/685"⟩, ⟨73, "DU/2017/510"⟩, ⟨74, "DU/2020/722"⟩, ⟨85, "DU/2020/2094"⟩, ⟨106, "DU/2021/422"⟩, ⟨109, "DU/2021/717"⟩, ⟨124, "DU/2020/1325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_802

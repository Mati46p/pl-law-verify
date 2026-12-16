import PlLaw.Ext

/-! DU/2016/1155: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1155
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/287" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/1315" => .uchylony
  | "DU/2022/143" => .uchylony
  | "DU/2022/1576" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2411" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/761" => .uchylony
  | "DU/2022/931" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2707"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/1155"⟩, ⟨1, "DU/2022/2707"⟩, ⟨6, "DU/2004/535"⟩, ⟨7, "DU/2004/535"⟩, ⟨8, "DU/2004/535"⟩, ⟨11, "DU/2021/2105"⟩, ⟨11, "DU/2022/2337"⟩, ⟨11, "DU/2022/2581"⟩, ⟨11, "DU/2014/827"⟩, ⟨12, "DU/2014/827"⟩, ⟨20, "DU/2004/535"⟩, ⟨25, "DU/2022/1576"⟩, ⟨25, "DU/2022/1967"⟩, ⟨25, "DU/2022/2411"⟩, ⟨25, "DU/2022/2687"⟩, ⟨25, "DU/2006/1200"⟩, ⟨26, "DU/2009/11"⟩, ⟨27, "DU/2009/11"⟩, ⟨29, "DU/2009/11"⟩, ⟨53, "DU/2009/11"⟩, ⟨54, "DU/2009/11"⟩, ⟨55, "DU/2009/11"⟩, ⟨56, "DU/2009/11"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/761"⟩, ⟨6, "DU/2022/931"⟩, ⟨11, "DU/2020/287"⟩, ⟨25, "DU/2022/1315"⟩, ⟨26, "DU/2022/143"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1155

import PlLaw.Ext

/-! DU/2022/2707: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2707
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2019/675" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2192" => .obowiazujacy
  | "DU/2021/2313" => .obowiazujacy
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2224" => .uchylony
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2506" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/761" => .uchylony
  | "DU/2022/813" => .uchylony
  | "DU/2022/931" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1137"⟩, ⟨0, "DU/2022/1488"⟩, ⟨0, "DU/2022/1967"⟩, ⟨0, "DU/2022/2180"⟩, ⟨0, "DU/2022/2236"⟩, ⟨0, "DU/2009/11"⟩, ⟨6, "DU/2015/478"⟩, ⟨81, "DU/1994/627"⟩, ⟨87, "DU/1997/926"⟩, ⟨93, "DU/2022/2339"⟩, ⟨93, "DU/2022/2640"⟩, ⟨93, "DU/1997/939"⟩, ⟨100, "DU/1998/887"⟩, ⟨101, "DU/2004/535"⟩, ⟨104, "DU/2009/308"⟩, ⟨108, "DU/2022/1137"⟩, ⟨108, "DU/2022/1488"⟩, ⟨108, "DU/2022/2180"⟩, ⟨108, "DU/2016/1155"⟩, ⟨109, "DU/2016/1947"⟩, ⟨127, "DU/2018/771"⟩, ⟨130, "DU/2019/675"⟩, ⟨131, "DU/2019/2200"⟩, ⟨131, "DU/2021/2105"⟩, ⟨132, "DU/2021/694"⟩, ⟨132, "DU/2021/1642"⟩, ⟨132, "DU/2021/2313"⟩, ⟨132, "DU/2021/2427"⟩, ⟨140, "DU/2021/1535"⟩, ⟨140, "DU/2021/1901"⟩, ⟨143, "DU/2021/2192"⟩, ⟨144, "DU/2021/2427"⟩, ⟨160, "DU/2022/1301"⟩, ⟨161, "DU/2022/2180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/143"⟩, ⟨81, "DU/2022/2483"⟩, ⟨87, "DU/2022/2651"⟩, ⟨93, "DU/2022/2324"⟩, ⟨100, "DU/2022/1009"⟩, ⟨101, "DU/2022/931"⟩, ⟨104, "DU/2022/2506"⟩, ⟨108, "DU/2022/761"⟩, ⟨109, "DU/2022/813"⟩, ⟨127, "DU/2022/2224"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2707

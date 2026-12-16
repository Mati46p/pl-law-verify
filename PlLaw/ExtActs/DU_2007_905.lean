import PlLaw.Ext

/-! DU/2007/905: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_905
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1874" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1526" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1854" => .uchylony
  | "DU/2021/1873" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2076" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/605" => .uchylony
  | "DU/2021/610" => .uchylony
  | "DU/2021/685" => .uchylony
  | "DU/2021/716" => .uchylony
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1505"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/905"⟩, ⟨1, "DU/2021/1505"⟩, ⟨10, "DU/2021/2105"⟩, ⟨10, "DU/2021/2106"⟩, ⟨10, "DU/1994/591"⟩, ⟨13, "DU/2021/868"⟩, ⟨13, "DU/2021/1093"⟩, ⟨13, "DU/2021/1505"⟩, ⟨13, "DU/2021/1642"⟩, ⟨13, "DU/2021/1873"⟩, ⟨13, "DU/1997/348"⟩, ⟨14, "DU/1997/348"⟩, ⟨17, "DU/1997/348"⟩, ⟨19, "DU/1997/348"⟩, ⟨20, "DU/1997/348"⟩, ⟨161, "DU/2021/1927"⟩, ⟨161, "DU/2021/2105"⟩, ⟨161, "DU/2021/2106"⟩, ⟨161, "DU/1992/86"⟩, ⟨194, "DU/2021/1981"⟩, ⟨194, "DU/2021/2052"⟩, ⟨194, "DU/1964/296"⟩, ⟨227, "DU/1997/348"⟩, ⟨277, "DU/1997/348"⟩, ⟨295, "DU/1964/296"⟩, ⟨317, "DU/1992/86"⟩, ⟨318, "DU/1992/86"⟩, ⟨320, "DU/1992/86"⟩, ⟨321, "DU/2004/535"⟩, ⟨322, "DU/1992/86"⟩, ⟨334, "DU/2004/535"⟩, ⟨342, "DU/1997/348"⟩, ⟨354, "DU/2020/2320"⟩, ⟨354, "DU/2021/2052"⟩, ⟨354, "DU/2000/1037"⟩, ⟨372, "DU/1966/151"⟩, ⟨372, "DU/1964/296"⟩, ⟨373, "DU/2021/1598"⟩, ⟨373, "DU/2021/2076"⟩, ⟨373, "DU/2021/2105"⟩, ⟨373, "DU/1997/926"⟩, ⟨383, "DU/2021/1595"⟩, ⟨383, "DU/2021/2140"⟩, ⟨383, "DU/2004/1546"⟩, ⟨396, "DU/2021/1093"⟩, ⟨396, "DU/2021/1873"⟩, ⟨396, "DU/2015/478"⟩, ⟨398, "DU/2018/9"⟩, ⟨400, "DU/2000/1037"⟩, ⟨411, "DU/1997/348"⟩, ⟨413, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1874"⟩, ⟨10, "DU/2021/217"⟩, ⟨13, "DU/2021/716"⟩, ⟨161, "DU/2021/1800"⟩, ⟨194, "DU/2021/1805"⟩, ⟨321, "DU/2021/685"⟩, ⟨354, "DU/2020/1526"⟩, ⟨372, "DU/2020/1427"⟩, ⟨373, "DU/2021/1540"⟩, ⟨383, "DU/2021/605"⟩, ⟨396, "DU/2021/610"⟩, ⟨398, "DU/2021/1854"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_905

import PlLaw.Ext

/-! DU/2022/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1210" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/1874" => .uchylony
  | "DU/2019/412" => .obowiazujacy
  | "DU/2020/1041" => .uchylony
  | "DU/2020/2268" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1047" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1797" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/2249" => .uchylony
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/332" => .uchylony
  | "DU/2021/442" => .uchylony
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/716" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨4, "DU/2007/343"⟩, ⟨5, "DU/2018/2538"⟩, ⟨5, "DU/2019/412"⟩, ⟨5, "DU/2019/1210"⟩, ⟨5, "DU/2019/1495"⟩, ⟨5, "DU/2019/1532"⟩, ⟨5, "DU/2021/1093"⟩, ⟨12, "DU/2020/374"⟩, ⟨13, "DU/2020/568"⟩, ⟨16, "DU/2021/255"⟩, ⟨16, "DU/2021/694"⟩, ⟨17, "DU/2022/1"⟩, ⟨45, "DU/2021/1505"⟩, ⟨45, "DU/2007/905"⟩, ⟨54, "DU/2020/2320"⟩, ⟨54, "DU/2012/1529"⟩, ⟨88, "DU/2016/1579"⟩, ⟨106, "DU/2021/1535"⟩, ⟨106, "DU/2021/2133"⟩, ⟨106, "DU/2021/2232"⟩, ⟨106, "DU/1997/484"⟩, ⟨114, "DU/2021/802"⟩, ⟨114, "DU/2021/1005"⟩, ⟨114, "DU/2021/1595"⟩, ⟨114, "DU/2021/2328"⟩, ⟨114, "DU/2021/2427"⟩, ⟨114, "DU/1994/627"⟩, ⟨117, "DU/2004/535"⟩, ⟨118, "DU/2018/2538"⟩, ⟨120, "DU/2021/1047"⟩, ⟨120, "DU/2022/1"⟩, ⟨120, "DU/2015/1223"⟩, ⟨121, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/716"⟩, ⟨4, "DU/2021/2249"⟩, ⟨12, "DU/2021/2095"⟩, ⟨45, "DU/2019/1874"⟩, ⟨54, "DU/2020/1041"⟩, ⟨88, "DU/2021/1797"⟩, ⟨106, "DU/2021/442"⟩, ⟨114, "DU/2020/2268"⟩, ⟨117, "DU/2021/685"⟩, ⟨120, "DU/2021/332"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_202

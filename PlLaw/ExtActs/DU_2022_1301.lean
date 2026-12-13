import PlLaw.Ext

/-! DU/2022/1301: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1301
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2020/1192" => .uchylony
  | "DU/2020/166" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1856" => .uchylony
  | "DU/2021/1923" => .uchylony
  | "DU/2021/1993" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/626" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1168" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/166" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/859" => .uchylony
  | "DU/2022/888" => .uchylony
  | "DU/2022/91" => .obowiazujacy
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1491"⟩, ⟨0, "DU/2021/2052"⟩, ⟨0, "DU/1960/168"⟩, ⟨5, "DU/1964/296"⟩, ⟨16, "DU/1966/151"⟩, ⟨31, "DU/2020/2320"⟩, ⟨31, "DU/2021/1177"⟩, ⟨31, "DU/1991/91"⟩, ⟨32, "DU/1991/350"⟩, ⟨33, "DU/1995/702"⟩, ⟨44, "DU/1997/926"⟩, ⟨58, "DU/2016/1947"⟩, ⟨76, "DU/2021/2105"⟩, ⟨76, "DU/2021/2427"⟩, ⟨76, "DU/2022/1265"⟩, ⟨76, "DU/1998/930"⟩, ⟨77, "DU/1999/930"⟩, ⟨81, "DU/2022/974"⟩, ⟨81, "DU/2022/1137"⟩, ⟨81, "DU/2004/535"⟩, ⟨82, "DU/2004/622"⟩, ⟨83, "DU/2022/91"⟩, ⟨83, "DU/2022/655"⟩, ⟨83, "DU/2022/764"⟩, ⟨83, "DU/2022/830"⟩, ⟨83, "DU/2006/1635"⟩, ⟨84, "DU/2009/1540"⟩, ⟨85, "DU/2015/1712"⟩, ⟨86, "DU/2022/835"⟩, ⟨86, "DU/2022/1079"⟩, ⟨86, "DU/2016/1947"⟩, ⟨97, "DU/2021/2105"⟩, ⟨97, "DU/2017/648"⟩, ⟨98, "DU/2018/771"⟩, ⟨102, "DU/2020/374"⟩, ⟨107, "DU/2020/875"⟩, ⟨108, "DU/2021/2105"⟩, ⟨108, "DU/2021/2349"⟩, ⟨108, "DU/2021/2427"⟩, ⟨108, "DU/2021/2469"⟩, ⟨119, "DU/2021/2490"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/735"⟩, ⟨5, "DU/2021/1805"⟩, ⟨16, "DU/2022/479"⟩, ⟨31, "DU/2020/1192"⟩, ⟨32, "DU/2021/1128"⟩, ⟨33, "DU/2022/166"⟩, ⟨44, "DU/2021/1540"⟩, ⟨76, "DU/2021/1993"⟩, ⟨77, "DU/2022/859"⟩, ⟨81, "DU/2022/931"⟩, ⟨82, "DU/2021/1856"⟩, ⟨83, "DU/2021/1923"⟩, ⟨84, "DU/2022/888"⟩, ⟨85, "DU/2020/166"⟩, ⟨86, "DU/2022/813"⟩, ⟨97, "DU/2021/626"⟩, ⟨98, "DU/2022/1168"⟩, ⟨102, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1301

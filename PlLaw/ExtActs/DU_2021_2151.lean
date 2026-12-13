import PlLaw.Ext

/-! DU/2021/2151: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2151
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2020/1114" => .uchylony
  | "DU/2020/1850" => .uchylony
  | "DU/2020/1893" => .uchylony
  | "DU/2020/2289" => .uchylony
  | "DU/2020/2361" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/1648" => .obowiazujacy
  | "DU/2021/779" => .uchylony
  | "DU/2021/784" => .obowiazujacy
  | "DU/2021/888" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/784"⟩, ⟨0, "DU/2021/1648"⟩, ⟨0, "DU/2013/21"⟩, ⟨81, "DU/2021/1648"⟩, ⟨81, "DU/1996/622"⟩, ⟨116, "DU/2009/666"⟩, ⟨119, "DU/2011/322"⟩, ⟨122, "DU/2013/888"⟩, ⟨181, "DU/2015/1688"⟩, ⟨186, "DU/2019/1403"⟩, ⟨186, "DU/2020/2361"⟩, ⟨194, "DU/2019/1579"⟩, ⟨194, "DU/2020/568"⟩, ⟨194, "DU/2020/695"⟩, ⟨194, "DU/2020/875"⟩, ⟨194, "DU/2020/2361"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/779"⟩, ⟨81, "DU/2021/888"⟩, ⟨116, "DU/2020/1850"⟩, ⟨119, "DU/2020/2289"⟩, ⟨122, "DU/2020/1114"⟩, ⟨181, "DU/2020/1893"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2151

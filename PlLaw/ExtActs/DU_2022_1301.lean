import PlLaw.Ext

/-! DU/2022/1301: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1301
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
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
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨5, "DU/1964/296"⟩, ⟨16, "DU/1966/151"⟩, ⟨31, "DU/1991/91"⟩, ⟨32, "DU/1991/350"⟩, ⟨33, "DU/1995/702"⟩, ⟨44, "DU/1997/926"⟩, ⟨58, "DU/2016/1947"⟩, ⟨76, "DU/1998/930"⟩, ⟨77, "DU/1999/930"⟩, ⟨81, "DU/2004/535"⟩, ⟨82, "DU/2004/622"⟩, ⟨83, "DU/2006/1635"⟩, ⟨84, "DU/2009/1540"⟩, ⟨85, "DU/2015/1712"⟩, ⟨86, "DU/2016/1947"⟩, ⟨98, "DU/2011/1175"⟩, ⟨102, "DU/2017/648"⟩, ⟨103, "DU/2018/771"⟩, ⟨107, "DU/2020/374"⟩, ⟨112, "DU/2020/875"⟩, ⟨112, "DU/1974/141"⟩, ⟨113, "DU/2021/2105"⟩, ⟨117, "DU/2004/535"⟩, ⟨124, "DU/2021/2490"⟩, ⟨170, "DU/1960/168"⟩, ⟨170, "DU/1991/91"⟩, ⟨170, "DU/1997/926"⟩, ⟨170, "DU/2004/535"⟩, ⟨170, "DU/2015/1712"⟩, ⟨170, "DU/2016/1947"⟩, ⟨170, "DU/2020/374"⟩, ⟨170, "DU/2020/875"⟩, ⟨170, "DU/2021/2490"⟩, ⟨170, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1301

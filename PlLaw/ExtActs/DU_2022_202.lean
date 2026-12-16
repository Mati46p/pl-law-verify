import PlLaw.Ext

/-! DU/2022/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨4, "DU/2007/343"⟩, ⟨5, "DU/2018/2538"⟩, ⟨12, "DU/2020/374"⟩, ⟨12, "DU/2005/1538"⟩, ⟨13, "DU/2020/568"⟩, ⟨16, "DU/2021/255"⟩, ⟨17, "DU/2022/1"⟩, ⟨33, "DU/2007/905"⟩, ⟨42, "DU/2012/1529"⟩, ⟨74, "DU/2016/1579"⟩, ⟨105, "DU/1994/627"⟩, ⟨106, "DU/1964/93"⟩, ⟨115, "DU/1964/93"⟩, ⟨117, "DU/1997/939"⟩, ⟨118, "DU/2022/2687"⟩, ⟨136, "DU/2022/2687"⟩, ⟨146, "DU/2004/535"⟩, ⟨147, "DU/2018/2538"⟩, ⟨149, "DU/2015/1223"⟩, ⟨150, "DU/2020/568"⟩, ⟨178, "DU/2003/535"⟩, ⟨180, "DU/1997/348"⟩, ⟨180, "DU/2018/2538"⟩, ⟨180, "DU/2020/568"⟩, ⟨180, "DU/2021/255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_202

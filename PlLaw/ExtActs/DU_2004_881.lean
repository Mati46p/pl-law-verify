import PlLaw.Ext

/-! DU/2004/881: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_881
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1383" => .uchylony
  | "DU/2020/2098" => .uchylony
  | "DU/2020/215" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/514" => .uchylony
  | "DU/2021/925" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/471"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/881"⟩, ⟨1, "DU/2020/471"⟩, ⟨5, "DU/2021/925"⟩, ⟨5, "DU/2016/542"⟩, ⟨15, "DU/2018/646"⟩, ⟨21, "DU/1994/414"⟩, ⟨38, "DU/1994/414"⟩, ⟨47, "DU/2010/618"⟩, ⟨47, "DU/2019/534"⟩, ⟨49, "DU/2010/618"⟩, ⟨81, "DU/2010/618"⟩, ⟨166, "DU/2016/542"⟩, ⟨169, "DU/2016/542"⟩, ⟨231, "DU/2016/542"⟩, ⟨321, "DU/1960/168"⟩, ⟨329, "DU/2018/646"⟩, ⟨391, "DU/1960/168"⟩, ⟨421, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/215"⟩, ⟨5, "DU/2021/514"⟩, ⟨15, "DU/2021/162"⟩, ⟨21, "DU/2020/1333"⟩, ⟨47, "DU/2020/1383"⟩, ⟨47, "DU/2020/2098"⟩, ⟨421, "DU/2020/1325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_881

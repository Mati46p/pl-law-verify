import PlLaw.Ext

/-! DU/2005/1111: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1111
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/50" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/194" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/198" => .obowiazujacy
  | "DU/2021/2070" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/1066" => .uchylony
  | "DU/2022/1087" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/1751" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/884" => .uchylony
  | "DU/2022/888" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1111"⟩, ⟨1, "DU/2022/2185"⟩, ⟨26, "DU/1964/93"⟩, ⟨55, "DU/2021/198"⟩, ⟨55, "DU/2019/50"⟩, ⟨92, "DU/1974/141"⟩, ⟨133, "DU/2022/1301"⟩, ⟨133, "DU/2022/1751"⟩, ⟨133, "DU/2009/1540"⟩, ⟨150, "DU/2021/2105"⟩, ⟨150, "DU/2022/24"⟩, ⟨150, "DU/2022/974"⟩, ⟨150, "DU/2022/1570"⟩, ⟨150, "DU/2018/646"⟩, ⟨151, "DU/2022/2164"⟩, ⟨151, "DU/2010/675"⟩, ⟨153, "DU/2018/646"⟩, ⟨159, "DU/2022/1722"⟩, ⟨159, "DU/1993/34"⟩, ⟨160, "DU/1993/34"⟩, ⟨161, "DU/1997/926"⟩, ⟨169, "DU/2022/1087"⟩, ⟨169, "DU/2005/565"⟩, ⟨182, "DU/2022/2185"⟩, ⟨182, "DU/1960/168"⟩, ⟨261, "DU/1991/493"⟩, ⟨262, "DU/1983/173"⟩, ⟨280, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1066"⟩, ⟨133, "DU/2022/888"⟩, ⟨150, "DU/2021/162"⟩, ⟨151, "DU/2022/884"⟩, ⟨161, "DU/2021/1540"⟩, ⟨169, "DU/2021/2070"⟩, ⟨182, "DU/2022/2000"⟩, ⟨261, "DU/2020/194"⟩, ⟨262, "DU/2020/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1111

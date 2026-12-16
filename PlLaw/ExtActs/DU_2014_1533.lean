import PlLaw.Ext

/-! DU/2014/1533: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1533
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1979/22" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1295" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/1793" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1383" => .uchylony
  | "DU/2020/1796" => .uchylony
  | "DU/2020/1957" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/735" => .uchylony
  | "DU/2020/85" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/1533"⟩, ⟨1, "DU/2020/284"⟩, ⟨5, "DU/2009/1240"⟩, ⟨26, "DU/1979/22"⟩, ⟨56, "DU/2019/2020"⟩, ⟨56, "DU/2020/1378"⟩, ⟨56, "DU/2006/1658"⟩, ⟨60, "DU/2020/374"⟩, ⟨60, "DU/2020/695"⟩, ⟨60, "DU/2020/875"⟩, ⟨60, "DU/2020/1086"⟩, ⟨60, "DU/2010/619"⟩, ⟨60, "DU/2010/618"⟩, ⟨60, "DU/2018/1668"⟩, ⟨61, "DU/2020/1957"⟩, ⟨61, "DU/2014/1533"⟩, ⟨73, "DU/2009/1240"⟩, ⟨183, "DU/2019/2136"⟩, ⟨183, "DU/2000/306"⟩, ⟨226, "DU/2016/2259"⟩, ⟨241, "DU/1964/93"⟩, ⟨290, "DU/2019/1495"⟩, ⟨290, "DU/2019/1571"⟩, ⟨290, "DU/2019/1655"⟩, ⟨290, "DU/2019/1680"⟩, ⟨290, "DU/2020/568"⟩, ⟨290, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1793"⟩, ⟨5, "DU/2019/869"⟩, ⟨56, "DU/2019/1295"⟩, ⟨60, "DU/2020/1796"⟩, ⟨60, "DU/2020/1383"⟩, ⟨60, "DU/2020/85"⟩, ⟨226, "DU/2020/735"⟩, ⟨290, "DU/2019/351"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1533

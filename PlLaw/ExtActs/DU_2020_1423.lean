import PlLaw.Ext

/-! DU/2020/1423: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1423
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/2206" => .uchylony
  | "DU/2019/1251" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2020/1041" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/266" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/868"⟩, ⟨5, "DU/1974/141"⟩, ⟨27, "DU/1997/926"⟩, ⟨27, "DU/2007/589"⟩, ⟨28, "DU/2020/956"⟩, ⟨28, "DU/2001/1148"⟩, ⟨29, "DU/2020/374"⟩, ⟨37, "DU/2020/695"⟩, ⟨37, "DU/2020/875"⟩, ⟨37, "DU/2020/979"⟩, ⟨37, "DU/2020/1086"⟩, ⟨38, "DU/2020/1086"⟩, ⟨49, "DU/2020/321"⟩, ⟨49, "DU/2020/568"⟩, ⟨49, "DU/2020/695"⟩, ⟨49, "DU/2020/875"⟩, ⟨49, "DU/2020/1291"⟩, ⟨49, "DU/1998/887"⟩, ⟨53, "DU/2012/1529"⟩, ⟨55, "DU/2009/1240"⟩, ⟨56, "DU/2009/1240"⟩, ⟨57, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2206"⟩, ⟨27, "DU/2020/1325"⟩, ⟨27, "DU/2019/1251"⟩, ⟨28, "DU/2020/729"⟩, ⟨49, "DU/2020/266"⟩, ⟨53, "DU/2020/1041"⟩, ⟨55, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1423

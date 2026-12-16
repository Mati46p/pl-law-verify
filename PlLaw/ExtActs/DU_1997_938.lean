import PlLaw.Ext

/-! DU/1997/938: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_938
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/2017" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/2439" => .uchylony
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1728" => .uchylony
  | "DU/2022/492" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/793" => .uchylony
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | "DU/2022/963" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/938"⟩, ⟨1, "DU/2022/655"⟩, ⟨19, "DU/2022/1488"⟩, ⟨19, "DU/2015/1513"⟩, ⟨20, "DU/2015/1513"⟩, ⟨65, "DU/1974/141"⟩, ⟨165, "DU/2022/1488"⟩, ⟨165, "DU/2005/1538"⟩, ⟨175, "DU/2015/1513"⟩, ⟨202, "DU/2015/1513"⟩, ⟨203, "DU/2015/1513"⟩, ⟨204, "DU/2015/1513"⟩, ⟨241, "DU/2022/872"⟩, ⟨241, "DU/2022/1692"⟩, ⟨241, "DU/2016/996"⟩, ⟨264, "DU/1997/939"⟩, ⟨266, "DU/2022/1358"⟩, ⟨266, "DU/2022/1488"⟩, ⟨266, "DU/2016/996"⟩, ⟨267, "DU/2012/855"⟩, ⟨271, "DU/2018/2017"⟩, ⟨271, "DU/1982/147"⟩, ⟨271, "DU/1996/703"⟩, ⟨290, "DU/1964/93"⟩, ⟨314, "DU/2015/1513"⟩, ⟨318, "DU/2019/1461"⟩, ⟨318, "DU/2000/718"⟩, ⟨319, "DU/1997/939"⟩, ⟨329, "DU/1964/296"⟩, ⟨364, "DU/2022/902"⟩, ⟨364, "DU/2001/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/492"⟩, ⟨19, "DU/2022/963"⟩, ⟨165, "DU/2022/1500"⟩, ⟨241, "DU/2022/793"⟩, ⟨264, "DU/2021/2439"⟩, ⟨266, "DU/2022/924"⟩, ⟨271, "DU/2022/1728"⟩, ⟨385, "DU/1992/360"⟩, ⟨385, "DU/1989/22"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_938

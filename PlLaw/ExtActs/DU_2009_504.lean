import PlLaw.Ext

/-! DU/2009/504: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_504
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2021/2490"⟩, ⟨31, "DU/1997/740"⟩, ⟨38, "DU/1960/168"⟩, ⟨75, "DU/1982/230"⟩, ⟨179, "DU/2022/1700"⟩, ⟨207, "DU/1997/740"⟩, ⟨215, "DU/2013/628"⟩, ⟨216, "DU/2013/628"⟩, ⟨234, "DU/2022/1700"⟩, ⟨279, "DU/1960/168"⟩, ⟨306, "DU/1994/414"⟩, ⟨380, "DU/2019/125"⟩, ⟨525, "DU/1999/549"⟩, ⟨536, "DU/2001/1148"⟩, ⟨537, "DU/1997/555"⟩, ⟨539, "DU/1971/114"⟩, ⟨540, "DU/1971/114"⟩, ⟨541, "DU/1971/114"⟩, ⟨546, "DU/1997/553"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨561, "DU/1997/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_504

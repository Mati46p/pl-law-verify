import PlLaw.Ext

/-! DU/2001/25: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_25
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | "DU/2025/1826" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1960/168"⟩, ⟨5, "DU/2018/646"⟩, ⟨7, "DU/2002/1360"⟩, ⟨11, "DU/1964/93"⟩, ⟨20, "DU/2002/1360"⟩, ⟨21, "DU/2016/542"⟩, ⟨21, "DU/2025/1826"⟩, ⟨23, "DU/2012/1203"⟩, ⟨24, "DU/1997/602"⟩, ⟨26, "DU/2015/1688"⟩, ⟨27, "DU/2009/666"⟩, ⟨28, "DU/2011/903"⟩, ⟨29, "DU/2001/627"⟩, ⟨30, "DU/2001/627"⟩, ⟨34, "DU/2013/888"⟩, ⟨35, "DU/2001/639"⟩, ⟨37, "DU/2023/1285"⟩, ⟨146, "DU/1964/93"⟩, ⟨175, "DU/2018/646"⟩, ⟨181, "DU/2011/322"⟩, ⟨211, "DU/2018/646"⟩, ⟨269, "DU/2016/1823"⟩, ⟨272, "DU/2016/1823"⟩, ⟨285, "DU/2016/1823"⟩, ⟨312, "DU/1964/296"⟩, ⟨335, "DU/2025/1826"⟩, ⟨336, "DU/2023/919"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_25

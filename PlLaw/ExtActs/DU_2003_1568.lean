import PlLaw.Ext

/-! DU/2003/1568: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1568
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/48" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1983/173"⟩, ⟨54, "DU/1997/539"⟩, ⟨83, "DU/1960/168"⟩, ⟨91, "DU/2017/1086"⟩, ⟨166, "DU/2001/627"⟩, ⟨217, "DU/1997/24"⟩, ⟨218, "DU/1997/539"⟩, ⟨219, "DU/1983/173"⟩, ⟨219, "DU/1997/553"⟩, ⟨245, "DU/2019/1696"⟩, ⟨265, "DU/1964/93"⟩, ⟨269, "DU/1964/93"⟩, ⟨333, "DU/2004/880"⟩, ⟨334, "DU/2004/880"⟩, ⟨336, "DU/2004/880"⟩, ⟨337, "DU/2004/880"⟩, ⟨338, "DU/2004/880"⟩, ⟨340, "DU/1960/168"⟩, ⟨341, "DU/1960/168"⟩, ⟨346, "DU/2004/880"⟩, ⟨346, "DU/1964/93"⟩, ⟨358, "DU/2003/717"⟩, ⟨370, "DU/2003/717"⟩, ⟨376, "DU/1960/168"⟩, ⟨383, "DU/1960/168"⟩, ⟨435, "DU/1997/740"⟩, ⟨518, "DU/1989/163"⟩, ⟨594, "DU/2017/1086"⟩, ⟨636, "DU/2017/1086"⟩, ⟨642, "DU/2017/1086"⟩, ⟨672, "DU/1983/173"⟩, ⟨674, "DU/2017/1086"⟩, ⟨676, "DU/2017/1086"⟩, ⟨681, "DU/1983/173"⟩, ⟨728, "DU/1960/168"⟩, ⟨806, "DU/2011/1092"⟩, ⟨834, "DU/2003/873"⟩, ⟨857, "DU/1964/296"⟩, ⟨960, "DU/1960/168"⟩, ⟨1016, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨982, "DU/1997/117"⟩, ⟨1044, "DU/1962/48"⟩, ⟨1065, "DU/1962/48"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1568

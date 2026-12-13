import PlLaw.Ext

/-! DU/2018/1118: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1118
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1800" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/1481" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1907" => .uchylony
  | "DU/2017/2062" => .uchylony
  | "DU/2017/209" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2201"⟩, ⟨0, "DU/2018/106"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/650"⟩, ⟨67, "DU/2017/1566"⟩, ⟨67, "DU/2007/590"⟩, ⟨71, "DU/2009/1240"⟩, ⟨72, "DU/2010/675"⟩, ⟨83, "DU/2018/106"⟩, ⟨83, "DU/2018/138"⟩, ⟨83, "DU/2018/650"⟩, ⟨83, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1907"⟩, ⟨0, "DU/2004/1800"⟩, ⟨67, "DU/2017/209"⟩, ⟨71, "DU/2005/2104"⟩, ⟨72, "DU/2017/2062"⟩, ⟨83, "DU/2017/1481"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1118

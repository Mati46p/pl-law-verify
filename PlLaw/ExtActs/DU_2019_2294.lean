import PlLaw.Ext

/-! DU/2019/2294: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2294
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/439" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/565"⟩, ⟨8, "DU/2011/1092"⟩, ⟨10, "DU/1995/439"⟩, ⟨11, "DU/2002/1270"⟩, ⟨13, "DU/2006/1635"⟩, ⟨14, "DU/2010/1131"⟩, ⟨17, "DU/2010/1427"⟩, ⟨41, "DU/2005/565"⟩, ⟨45, "DU/2014/498"⟩, ⟨46, "DU/2014/1741"⟩, ⟨49, "DU/2016/781"⟩, ⟨60, "DU/2019/60"⟩, ⟨81, "DU/2020/695"⟩, ⟨86, "DU/1995/439"⟩, ⟨86, "DU/2006/1635"⟩, ⟨86, "DU/2014/1741"⟩, ⟨86, "DU/2019/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2294

import PlLaw.Ext

/-! DU/2017/1200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2014/1138" => .obowiazujacy
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2015/2198" => .obowiazujacy
  | "DU/2016/1355" => .obowiazujacy
  | "DU/2016/1536" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2016/2142" => .uchylony
  | "DU/2017/1015" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨64, "DU/2016/2003"⟩, ⟨64, "DU/2017/1015"⟩, ⟨64, "DU/2001/1381"⟩, ⟨69, "DU/2016/1579"⟩, ⟨69, "DU/2011/696"⟩, ⟨83, "DU/2014/1138"⟩, ⟨83, "DU/2014/1491"⟩, ⟨83, "DU/2015/2198"⟩, ⟨83, "DU/2016/1355"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1793"⟩, ⟨64, "DU/2016/2142"⟩, ⟨69, "DU/2016/1536"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1200

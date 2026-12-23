import PlLaw.Ext

/-! DU/2016/1986: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1986
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2014/1695" => .uchylony
  | "DU/2015/775" => .uchylony
  | "DU/2016/1052" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨32, "DU/2016/266"⟩, ⟨32, "DU/2016/1165"⟩, ⟨32, "DU/2016/1948"⟩, ⟨32, "DU/2006/1199"⟩, ⟨72, "DU/2016/266"⟩, ⟨72, "DU/2016/1052"⟩, ⟨72, "DU/2016/1165"⟩, ⟨72, "DU/2007/343"⟩, ⟨73, "DU/2016/1052"⟩, ⟨73, "DU/2016/1165"⟩, ⟨74, "DU/2016/1165"⟩, ⟨79, "DU/2016/1165"⟩, ⟨91, "DU/2016/1265"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1059"⟩, ⟨32, "DU/2015/775"⟩, ⟨72, "DU/2014/1695"⟩, ⟨72, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1986

import PlLaw.Ext

/-! DU/2017/990: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_990
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/741" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/528" => .obowiazujacy
  | "DU/2016/2147" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/353" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2016/2260"⟩, ⟨21, "DU/2017/624"⟩, ⟨21, "DU/2017/820"⟩, ⟨21, "DU/1997/741"⟩, ⟨22, "DU/2008/1227"⟩, ⟨30, "DU/2014/40"⟩, ⟨30, "DU/2015/528"⟩, ⟨30, "DU/2016/2260"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2016/2147"⟩, ⟨22, "DU/2016/353"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_990

import PlLaw.Ext

/-! DU/2017/952: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_952
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2016/1137" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2017/244" => .obowiazujacy
  | "DU/2017/489" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/773" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2138"⟩, ⟨0, "DU/2017/244"⟩, ⟨0, "DU/2017/768"⟩, ⟨0, "DU/2017/773"⟩, ⟨0, "DU/1997/553"⟩, ⟨5, "DU/2017/624"⟩, ⟨5, "DU/2017/777"⟩, ⟨5, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1137"⟩, ⟨5, "DU/2017/489"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_952

import PlLaw.Ext

/-! DU/2017/1509: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1509
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2016/1629" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2042" => .uchylony
  | "DU/2016/2147" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2260"⟩, ⟨0, "DU/2017/624"⟩, ⟨0, "DU/2017/820"⟩, ⟨0, "DU/1997/741"⟩, ⟨94, "DU/2016/1948"⟩, ⟨94, "DU/2017/60"⟩, ⟨94, "DU/1989/163"⟩, ⟨97, "DU/2016/2260"⟩, ⟨97, "DU/2017/624"⟩, ⟨97, "DU/2005/1418"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/2147"⟩, ⟨94, "DU/2016/1629"⟩, ⟨97, "DU/2016/2042"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1509

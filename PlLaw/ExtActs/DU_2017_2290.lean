import PlLaw.Ext

/-! DU/2017/2290: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2290
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2014/1088" => .obowiazujacy
  | "DU/2016/1928" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2017/2168" => .uchylony
  | "DU/2017/285" => .uchylony
  | "DU/2017/519" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/624"⟩, ⟨0, "DU/2006/1199"⟩, ⟨91, "DU/2001/627"⟩, ⟨95, "DU/2016/1948"⟩, ⟨95, "DU/2017/624"⟩, ⟨95, "DU/2006/1200"⟩, ⟨116, "DU/2014/1088"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/285"⟩, ⟨91, "DU/2017/519"⟩, ⟨94, "DU/2017/2168"⟩, ⟨94, "DU/2004/1807"⟩, ⟨95, "DU/2016/1928"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2290

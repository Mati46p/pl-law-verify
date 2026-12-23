import PlLaw.Ext

/-! DU/2017/1503: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1503
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2016/1512" => .uchylony
  | "DU/2016/2048" => .obowiazujacy
  | "DU/2016/58" => .uchylony
  | "DU/2017/1006" => .uchylony
  | "DU/2017/1037" => .uchylony
  | "DU/2017/5" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/386"⟩, ⟨13, "DU/2017/624"⟩, ⟨13, "DU/2003/2221"⟩, ⟨14, "DU/2004/897"⟩, ⟨20, "DU/2017/5"⟩, ⟨25, "DU/2017/623"⟩, ⟨28, "DU/2017/624"⟩, ⟨59, "DU/2016/2048"⟩, ⟨59, "DU/2017/624"⟩, ⟨59, "DU/2008/634"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1006"⟩, ⟨13, "DU/2016/58"⟩, ⟨14, "DU/2017/1037"⟩, ⟨59, "DU/2016/1512"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1503

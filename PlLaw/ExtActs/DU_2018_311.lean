import PlLaw.Ext

/-! DU/2018/311: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_311
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2007/427" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1856" => .uchylony
  | "DU/2017/278" => .uchylony
  | "DU/2017/562" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/624"⟩, ⟨12, "DU/2007/427"⟩, ⟨17, "DU/2017/624"⟩, ⟨17, "DU/2017/892"⟩, ⟨17, "DU/2017/935"⟩, ⟨17, "DU/2017/1475"⟩, ⟨17, "DU/2015/349"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/278"⟩, ⟨0, "DU/2015/308"⟩, ⟨12, "DU/2017/1856"⟩, ⟨17, "DU/2017/562"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_311

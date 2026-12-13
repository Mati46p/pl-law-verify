import PlLaw.Ext

/-! DU/2017/1600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2016/1721" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1463" => .uchylony
  | "DU/2017/1530" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/857"⟩, ⟨33, "DU/2016/1948"⟩, ⟨33, "DU/2016/2260"⟩, ⟨33, "DU/2016/2261"⟩, ⟨33, "DU/2017/1530"⟩, ⟨33, "DU/2006/1592"⟩, ⟨42, "DU/2006/1592"⟩, ⟨43, "DU/2006/1592"⟩, ⟨44, "DU/2006/1592"⟩, ⟨45, "DU/2006/1592"⟩, ⟨46, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1463"⟩, ⟨33, "DU/2016/1721"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1600

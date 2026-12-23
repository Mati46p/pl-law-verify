import PlLaw.Ext

/-! DU/2016/1991: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1991
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | "DU/2016/1131" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1592" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/566" => .obowiazujacy
  | "DU/2016/672" => .uchylony
  | "DU/2016/704" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1592"⟩, ⟨0, "DU/2007/1379"⟩, ⟨1, "DU/2016/831"⟩, ⟨1, "DU/2016/903"⟩, ⟨1, "DU/2016/1250"⟩, ⟨1, "DU/2016/1427"⟩, ⟨1, "DU/2016/1933"⟩, ⟨1, "DU/2001/627"⟩, ⟨5, "DU/2014/1133"⟩, ⟨5, "DU/2016/566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/704"⟩, ⟨1, "DU/2016/672"⟩, ⟨4, "DU/2016/1131"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1991

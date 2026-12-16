import PlLaw.Ext

/-! DU/2008/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨158, "DU/1920/178"⟩, ⟨159, "DU/1959/62"⟩, ⟨161, "DU/1990/461"⟩, ⟨164, "DU/1990/462"⟩, ⟨174, "DU/2000/1118"⟩, ⟨175, "DU/2002/1270"⟩, ⟨176, "DU/2003/1176"⟩, ⟨191, "DU/2004/593"⟩, ⟨198, "DU/2004/2135"⟩, ⟨199, "DU/2006/1043"⟩, ⟨208, "DU/2006/1635"⟩, ⟨216, "DU/2007/1170"⟩, ⟨217, "DU/2007/1280"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1175"⟩, ⟨194, "DU/2004/1001"⟩, ⟨197, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1367

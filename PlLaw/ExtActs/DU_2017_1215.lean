import PlLaw.Ext

/-! DU/2017/1215: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1215
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨48, "DU/1991/131"⟩, ⟨51, "DU/1995/243"⟩, ⟨56, "DU/2007/493"⟩, ⟨63, "DU/2011/1368"⟩, ⟨64, "DU/2012/1068"⟩, ⟨67, "DU/2014/1133"⟩, ⟨73, "DU/2014/1133"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1215

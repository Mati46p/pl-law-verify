import PlLaw.Ext

/-! DU/2015/1320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1368"⟩, ⟨82, "DU/1974/141"⟩, ⟨116, "DU/1961/320"⟩, ⟨117, "DU/2001/1545"⟩, ⟨124, "DU/2008/1055"⟩, ⟨133, "DU/2012/1068"⟩, ⟨190, "DU/1961/320"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1320

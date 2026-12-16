import PlLaw.Ext

/-! DU/2019/399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/1200" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨38, "DU/1991/179"⟩, ⟨39, "DU/2001/1381"⟩, ⟨47, "DU/2006/1410"⟩, ⟨57, "DU/2006/1592"⟩, ⟨58, "DU/2004/2135"⟩, ⟨60, "DU/2011/696"⟩, ⟨65, "DU/2001/1381"⟩, ⟨82, "DU/2017/1200"⟩, ⟨85, "DU/2011/696"⟩, ⟨101, "DU/2005/565"⟩, ⟨109, "DU/2021/1559"⟩, ⟨121, "DU/1991/179"⟩, ⟨121, "DU/2011/696"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_399

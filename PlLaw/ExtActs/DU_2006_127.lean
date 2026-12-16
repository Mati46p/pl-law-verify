import PlLaw.Ext

/-! DU/2006/127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/288" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/1424" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2004/287"⟩, ⟨18, "DU/1960/168"⟩, ⟨26, "DU/2006/1225"⟩, ⟨58, "DU/2018/646"⟩, ⟨134, "DU/2004/625"⟩, ⟨217, "DU/2013/1650"⟩, ⟨261, "DU/1964/93"⟩, ⟨264, "DU/2018/1629"⟩, ⟨266, "DU/2000/1037"⟩, ⟨278, "DU/2018/1629"⟩, ⟨453, "DU/2006/127"⟩, ⟨455, "DU/2025/1795"⟩, ⟨462, "DU/2025/1795"⟩, ⟨476, "DU/2025/1424"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨452, "DU/2004/288"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_127

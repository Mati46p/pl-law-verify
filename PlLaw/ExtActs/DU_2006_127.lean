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
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2004/287"⟩, ⟨17, "DU/1960/168"⟩, ⟨25, "DU/2006/1225"⟩, ⟨53, "DU/2018/646"⟩, ⟨127, "DU/2004/625"⟩, ⟨216, "DU/2013/1650"⟩, ⟨259, "DU/1964/93"⟩, ⟨262, "DU/2018/1629"⟩, ⟨264, "DU/2000/1037"⟩, ⟨272, "DU/2018/1629"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨449, "DU/2004/288"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_127

import PlLaw.Ext

/-! DU/2016/1435: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1435
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1540" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2015/801" => .obowiazujacy
  | "DU/2015/851" => .obowiazujacy
  | "DU/2016/217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2015/1358"⟩, ⟨103, "DU/2015/378"⟩, ⟨211, "DU/1964/93"⟩, ⟨233, "DU/2014/1146"⟩, ⟨244, "DU/2014/1146"⟩, ⟨253, "DU/1964/93"⟩, ⟨333, "DU/1964/93"⟩, ⟨337, "DU/2015/851"⟩, ⟨339, "DU/2014/1540"⟩, ⟨339, "DU/2015/801"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨233, "DU/2016/217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1435

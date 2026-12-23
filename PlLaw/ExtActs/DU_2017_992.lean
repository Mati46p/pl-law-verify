import PlLaw.Ext

/-! DU/2017/992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/636" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1735" => .obowiazujacy
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2020" => .obowiazujacy
  | "DU/2016/372" => .uchylony
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/960"⟩, ⟨0, "DU/2016/1265"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/2020"⟩, ⟨0, "DU/2017/396"⟩, ⟨0, "DU/1999/636"⟩, ⟨12, "DU/2015/1066"⟩, ⟨12, "DU/2015/1735"⟩, ⟨12, "DU/2016/960"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/372"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_992

import PlLaw.Ext

/-! DU/2016/815: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_815
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2013/1069" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/380" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨52, "DU/2015/978"⟩, ⟨52, "DU/2016/542"⟩, ⟨52, "DU/2001/636"⟩, ⟨53, "DU/2016/585"⟩, ⟨53, "DU/1964/93"⟩, ⟨55, "DU/2016/542"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨52, "DU/2013/1069"⟩, ⟨53, "DU/2016/380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_815

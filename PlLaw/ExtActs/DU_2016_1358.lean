import PlLaw.Ext

/-! DU/2016/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2014/101" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/394" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨1, "DU/1991/91"⟩, ⟨5, "DU/2015/1311"⟩, ⟨5, "DU/2015/1513"⟩, ⟨5, "DU/2016/178"⟩, ⟨5, "DU/2016/394"⟩, ⟨5, "DU/2016/615"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/101"⟩, ⟨1, "DU/2014/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1358

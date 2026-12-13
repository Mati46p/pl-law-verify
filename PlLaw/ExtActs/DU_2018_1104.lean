import PlLaw.Ext

/-! DU/2018/1104: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1104
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2017/1201" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1025" => .uchylony
  | "DU/2018/155" => .uchylony
  | "DU/2018/470" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨6, "DU/1964/296"⟩, ⟨11, "DU/1966/151"⟩, ⟨12, "DU/2018/650"⟩, ⟨12, "DU/2018/723"⟩, ⟨12, "DU/2018/730"⟩, ⟨12, "DU/2018/771"⟩, ⟨12, "DU/2018/1000"⟩, ⟨12, "DU/2010/530"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1025"⟩, ⟨6, "DU/2018/155"⟩, ⟨11, "DU/2017/1201"⟩, ⟨12, "DU/2018/470"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1104

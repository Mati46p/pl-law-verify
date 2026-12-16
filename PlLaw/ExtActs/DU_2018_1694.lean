import PlLaw.Ext

/-! DU/2018/1694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2017/2128" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1137"⟩, ⟨0, "DU/2001/43"⟩, ⟨29, "DU/2018/1000"⟩, ⟨29, "DU/2018/1076"⟩, ⟨29, "DU/2018/1608"⟩, ⟨29, "DU/2018/1629"⟩, ⟨29, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2128"⟩, ⟨29, "DU/2018/917"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1694

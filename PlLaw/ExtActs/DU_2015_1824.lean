import PlLaw.Ext

/-! DU/2015/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1988/84" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/85"⟩, ⟨2, "DU/1964/93"⟩, ⟨5, "DU/2015/1240"⟩, ⟨10, "DU/2015/1240"⟩, ⟨23, "DU/1964/93"⟩, ⟨33, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1988/84"⟩, ⟨2, "DU/2014/121"⟩, ⟨10, "DU/2001/1080"⟩, ⟨33, "DU/2013/1030"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1824

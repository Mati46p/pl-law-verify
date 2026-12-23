import PlLaw.Ext

/-! DU/2016/34: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_34
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2014/1111" => .uchylony
  | "DU/2015/121" => .uchylony
  | "DU/2015/2058" => .uchylony
  | "DU/2015/812" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1505"⟩, ⟨45, "DU/1997/943"⟩, ⟨46, "DU/1998/887"⟩, ⟨52, "DU/2001/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1111"⟩, ⟨45, "DU/2015/812"⟩, ⟨46, "DU/2015/121"⟩, ⟨51, "DU/2001/1403"⟩, ⟨52, "DU/2015/2058"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_34

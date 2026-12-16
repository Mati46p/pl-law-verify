import PlLaw.Ext

/-! DU/2016/2001: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2001
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/151"⟩, ⟨14, "DU/2013/1446"⟩, ⟨15, "DU/2014/970"⟩, ⟨16, "DU/2015/541"⟩, ⟨21, "DU/2015/1273"⟩, ⟨25, "DU/2015/2183"⟩, ⟨26, "DU/2015/2281"⟩, ⟨61, "DU/2013/1446"⟩, ⟨61, "DU/2015/2281"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2001

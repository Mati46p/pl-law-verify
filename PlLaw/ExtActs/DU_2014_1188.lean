import PlLaw.Ext

/-! DU/2014/1188: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1188
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1015" => .uchylony
  | "DU/2012/1356" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/788" => .uchylony
  | "DU/2013/135" => .uchylony
  | "DU/2013/1439" => .obowiazujacy
  | "DU/2013/182" => .uchylony
  | "DU/2014/1015" => .uchylony
  | "DU/2014/822" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/887"⟩, ⟨180, "DU/2012/1529"⟩, ⟨180, "DU/2013/1439"⟩, ⟨180, "DU/1964/59"⟩, ⟨183, "DU/1966/151"⟩, ⟨184, "DU/2013/1563"⟩, ⟨184, "DU/2014/822"⟩, ⟨184, "DU/1982/230"⟩, ⟨187, "DU/2004/593"⟩, ⟨188, "DU/2004/2135"⟩, ⟨194, "DU/2010/530"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/135"⟩, ⟨180, "DU/2012/788"⟩, ⟨183, "DU/2012/1015"⟩, ⟨184, "DU/2012/1356"⟩, ⟨187, "DU/2013/182"⟩, ⟨188, "DU/2008/1027"⟩, ⟨194, "DU/2014/1015"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1188

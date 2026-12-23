import PlLaw.Ext

/-! DU/2015/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/207" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2013/1409" => .uchylony
  | "DU/2014/1628" => .uchylony
  | "DU/2015/199" => .uchylony
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/86" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨84, "DU/2003/717"⟩, ⟨87, "DU/2006/1635"⟩, ⟨90, "DU/2006/1844"⟩, ⟨91, "DU/2015/211"⟩, ⟨91, "DU/1983/207"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1409"⟩, ⟨84, "DU/2015/199"⟩, ⟨87, "DU/2014/1628"⟩, ⟨91, "DU/2015/86"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_443

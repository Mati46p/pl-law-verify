import PlLaw.Ext

/-! DU/2015/2355: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2355
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1446" => .uchylony
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/2184" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/926"⟩, ⟨14, "DU/2015/1513"⟩, ⟨14, "DU/2015/2184"⟩, ⟨32, "DU/1983/173"⟩, ⟨46, "DU/1983/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2015/1269"⟩, ⟨20, "DU/2015/1269"⟩, ⟨31, "DU/2015/1269"⟩, ⟨32, "DU/2015/1446"⟩, ⟨45, "DU/2015/1269"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2355

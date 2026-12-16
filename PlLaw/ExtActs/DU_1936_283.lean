import PlLaw.Ext

/-! DU/1936/283: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1936_283
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1924/927" => .uchylony
  | "DU/1934/509" => .uchylony
  | "DU/1936/283" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2016/296" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1936/283"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1997/554"⟩, ⟨1, "DU/1997/1083"⟩, ⟨2, "DU/2006/501"⟩, ⟨3, "DU/2015/1830"⟩, ⟨5, "DU/1997/554"⟩, ⟨5, "DU/1997/1083"⟩, ⟨6, "DU/2006/501"⟩, ⟨7, "DU/2015/1830"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨141, "DU/1924/927"⟩, ⟨144, "DU/1934/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1936_283

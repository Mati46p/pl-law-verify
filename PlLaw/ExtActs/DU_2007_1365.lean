import PlLaw.Ext

/-! DU/2007/1365: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1365
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2005/266" => .uchylony
  | "DU/2007/1365" => .obowiazujacy
  | "DU/2010/1287" => .uchylony
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/2007/1365"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2008/733"⟩, ⟨2, "DU/2012/840"⟩, ⟨4, "DU/2008/733"⟩, ⟨5, "DU/2012/840"⟩, ⟨7, "DU/2001/733"⟩, ⟨14, "DU/1989/163"⟩, ⟨28, "DU/1964/296"⟩, ⟨52, "DU/1945/279"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨7, "DU/2005/266"⟩, ⟨14, "DU/2010/1287"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1365

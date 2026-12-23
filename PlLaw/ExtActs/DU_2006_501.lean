import PlLaw.Ext

/-! DU/2006/501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1936/283" => .obowiazujacy
  | "DU/1945/164" => .obowiazujacy
  | "DU/1946/305" => .obowiazujacy
  | "DU/1946/382" => .uchylony
  | "DU/1948/154" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1606" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/42"⟩, ⟨1, "DU/1936/282"⟩, ⟨4, "DU/1936/283"⟩, ⟨4, "DU/1997/554"⟩, ⟨7, "DU/1945/164"⟩, ⟨7, "DU/1946/305"⟩, ⟨7, "DU/1948/154"⟩, ⟨10, "DU/1964/296"⟩, ⟨11, "DU/2005/2253"⟩, ⟨11, "DU/2000/718"⟩, ⟨14, "DU/2005/565"⟩, ⟨14, "DU/2006/65"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1946/382"⟩, ⟨11, "DU/2005/1606"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_501

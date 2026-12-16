import PlLaw.Ext

/-! DU/2016/749: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_749
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1988/2" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1016"⟩, ⟨37, "DU/1933/311"⟩, ⟨47, "DU/1959/62"⟩, ⟨48, "DU/1997/24"⟩, ⟨58, "DU/2005/141"⟩, ⟨61, "DU/2006/1592"⟩, ⟨65, "DU/2010/1228"⟩, ⟨84, "DU/1974/141"⟩, ⟨110, "DU/2010/1228"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨113, "DU/1988/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_749

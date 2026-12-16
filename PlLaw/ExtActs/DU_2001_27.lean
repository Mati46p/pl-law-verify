import PlLaw.Ext

/-! DU/2001/27: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_27
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/567" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2007/873" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | "DU/2026/39" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/348"⟩, ⟨15, "DU/1982/210"⟩, ⟨19, "DU/1994/388"⟩, ⟨22, "DU/1997/741"⟩, ⟨33, "DU/1982/210"⟩, ⟨53, "DU/1982/210"⟩, ⟨93, "DU/2001/733"⟩, ⟨110, "DU/2002/1679"⟩, ⟨116, "DU/1982/210"⟩, ⟨172, "DU/1995/654"⟩, ⟨186, "DU/1997/741"⟩, ⟨187, "DU/2002/1922"⟩, ⟨191, "DU/2002/1679"⟩, ⟨211, "DU/1964/93"⟩, ⟨241, "DU/1994/388"⟩, ⟨255, "DU/1997/741"⟩, ⟨257, "DU/2002/1679"⟩, ⟨307, "DU/1994/388"⟩, ⟨308, "DU/1994/388"⟩, ⟨313, "DU/1994/388"⟩, ⟨328, "DU/1997/741"⟩, ⟨343, "DU/2002/1679"⟩, ⟨346, "DU/1964/93"⟩, ⟨393, "DU/1982/147"⟩, ⟨403, "DU/2008/1459"⟩, ⟨408, "DU/1994/567"⟩, ⟨411, "DU/2002/1679"⟩, ⟨415, "DU/1964/93"⟩, ⟨418, "DU/1964/296"⟩, ⟨436, "DU/1982/210"⟩, ⟨440, "DU/2026/39"⟩, ⟨441, "DU/2025/1077"⟩, ⟨443, "DU/2007/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_27

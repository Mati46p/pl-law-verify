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
  | "DU/2008/1459" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/348"⟩, ⟨15, "DU/1982/210"⟩, ⟨19, "DU/1994/388"⟩, ⟨22, "DU/1997/741"⟩, ⟨33, "DU/1982/210"⟩, ⟨53, "DU/1982/210"⟩, ⟨93, "DU/2001/733"⟩, ⟨111, "DU/2002/1679"⟩, ⟨117, "DU/1982/210"⟩, ⟨150, "DU/1995/654"⟩, ⟨179, "DU/1995/654"⟩, ⟨193, "DU/1997/741"⟩, ⟨194, "DU/2002/1922"⟩, ⟨198, "DU/2002/1679"⟩, ⟨218, "DU/1964/93"⟩, ⟨250, "DU/1994/388"⟩, ⟨264, "DU/1997/741"⟩, ⟨266, "DU/2002/1679"⟩, ⟨308, "DU/1994/388"⟩, ⟨316, "DU/1994/388"⟩, ⟨317, "DU/1994/388"⟩, ⟨322, "DU/1994/388"⟩, ⟨341, "DU/1997/741"⟩, ⟨358, "DU/2002/1679"⟩, ⟨361, "DU/1964/93"⟩, ⟨408, "DU/1982/147"⟩, ⟨418, "DU/2008/1459"⟩, ⟨423, "DU/1994/567"⟩, ⟨426, "DU/2002/1679"⟩, ⟨430, "DU/1964/93"⟩, ⟨433, "DU/1964/296"⟩, ⟨452, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_27

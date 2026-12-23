import PlLaw.Ext

/-! DU/2000/1027: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1027
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/773" => .uchylony
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/437" => .uchylony
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨0, "DU/1997/840"⟩, ⟨0, "DU/1999/729"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/548"⟩, ⟨4, "DU/1997/555"⟩, ⟨4, "DU/1999/931"⟩, ⟨4, "DU/2000/580"⟩, ⟨4, "DU/2000/717"⟩, ⟨5, "DU/1993/211"⟩, ⟨5, "DU/1996/496"⟩, ⟨5, "DU/1997/554"⟩, ⟨5, "DU/1998/668"⟩, ⟨5, "DU/2000/356"⟩, ⟨10, "DU/2000/136"⟩, ⟨14, "DU/1997/939"⟩, ⟨14, "DU/1998/1118"⟩, ⟨14, "DU/1999/399"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2000/852"⟩, ⟨10, "DU/1998/773"⟩, ⟨10, "DU/1999/437"⟩, ⟨10, "DU/1994/344"⟩, ⟨14, "DU/1998/1063"⟩, ⟨14, "DU/1999/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1027

import PlLaw.Ext

/-! DU/2003/1061: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1061
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/155" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨0, "DU/1997/840"⟩, ⟨0, "DU/1999/729"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/548"⟩, ⟨0, "DU/2000/1027"⟩, ⟨0, "DU/2001/1071"⟩, ⟨10, "DU/1997/555"⟩, ⟨10, "DU/1999/931"⟩, ⟨10, "DU/2000/580"⟩, ⟨10, "DU/2000/717"⟩, ⟨10, "DU/2000/1027"⟩, ⟨10, "DU/2001/1071"⟩, ⟨10, "DU/2001/1149"⟩, ⟨10, "DU/2002/676"⟩, ⟨10, "DU/2003/155"⟩, ⟨13, "DU/1997/557"⟩, ⟨13, "DU/1997/1083"⟩, ⟨13, "DU/1999/931"⟩, ⟨13, "DU/2000/701"⟩, ⟨13, "DU/2000/1268"⟩, ⟨13, "DU/2001/1071"⟩, ⟨13, "DU/2001/1194"⟩, ⟨13, "DU/2002/676"⟩, ⟨13, "DU/2002/1679"⟩, ⟨27, "DU/2003/155"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1216"⟩, ⟨10, "DU/2000/852"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1061

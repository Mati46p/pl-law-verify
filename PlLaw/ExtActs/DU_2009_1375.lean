import PlLaw.Ext

/-! DU/2009/1375: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1375
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨79, "DU/1996/350"⟩, ⟨80, "DU/1997/555"⟩, ⟨81, "DU/1997/738"⟩, ⟨88, "DU/1997/679"⟩, ⟨89, "DU/1998/1125"⟩, ⟨94, "DU/1998/1016"⟩, ⟨104, "DU/2001/1070"⟩, ⟨105, "DU/2001/1148"⟩, ⟨106, "DU/2002/1270"⟩, ⟨110, "DU/2009/157"⟩, ⟨131, "DU/2001/1070"⟩, ⟨143, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1985/138"⟩, ⟨85, "DU/1997/643"⟩, ⟨107, "DU/2002/2052"⟩, ⟨108, "DU/2003/424"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1375

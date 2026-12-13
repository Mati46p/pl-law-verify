import PlLaw.Ext

/-! DU/2003/1864: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1864
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/655" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2003/1568"⟩, ⟨17, "DU/1997/943"⟩, ⟨18, "DU/1998/887"⟩, ⟨22, "DU/2001/42"⟩, ⟨22, "DU/2002/221"⟩, ⟨22, "DU/2002/1271"⟩, ⟨22, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/954"⟩, ⟨0, "DU/2002/655"⟩, ⟨17, "DU/2003/1548"⟩, ⟨19, "DU/2000/960"⟩, ⟨22, "DU/2002/2052"⟩, ⟨25, "DU/2002/655"⟩, ⟨34, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1864

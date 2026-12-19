import PlLaw.Ext

/-! DU/2005/757: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_757
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1180" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1953" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨94, "DU/1971/114"⟩, ⟨95, "DU/1991/350"⟩, ⟨97, "DU/1997/553"⟩, ⟨98, "DU/1997/602"⟩, ⟨105, "DU/1997/738"⟩, ⟨106, "DU/1997/740"⟩, ⟨113, "DU/2002/1112"⟩, ⟨129, "DU/2003/1176"⟩, ⟨132, "DU/2003/1953"⟩, ⟨157, "DU/1997/553"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨121, "DU/2002/1180"⟩, ⟨125, "DU/2003/1175"⟩, ⟨157, "DU/2000/960"⟩, ⟨157, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_757

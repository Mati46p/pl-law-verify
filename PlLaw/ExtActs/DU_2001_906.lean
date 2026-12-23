import PlLaw.Ext

/-! DU/2001/906: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_906
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1994/414"⟩, ⟨6, "DU/1994/414"⟩, ⟨14, "DU/2010/675"⟩, ⟨18, "DU/1994/414"⟩, ⟨26, "DU/2001/627"⟩, ⟨27, "DU/2001/627"⟩, ⟨29, "DU/1994/414"⟩, ⟨30, "DU/1994/414"⟩, ⟨35, "DU/2010/675"⟩, ⟨36, "DU/1994/414"⟩, ⟨44, "DU/1999/412"⟩, ⟨45, "DU/1994/414"⟩, ⟨47, "DU/1985/60"⟩, ⟨68, "DU/2003/1568"⟩, ⟨69, "DU/2003/1568"⟩, ⟨82, "DU/2008/1227"⟩, ⟨105, "DU/1994/414"⟩, ⟨108, "DU/1994/414"⟩, ⟨109, "DU/2000/1321"⟩, ⟨112, "DU/2002/1204"⟩, ⟨123, "DU/2001/627"⟩, ⟨132, "DU/1997/741"⟩, ⟨145, "DU/2003/717"⟩, ⟨162, "DU/1999/412"⟩, ⟨164, "DU/2003/789"⟩, ⟨168, "DU/1995/78"⟩, ⟨170, "DU/2009/1240"⟩, ⟨180, "DU/1983/173"⟩, ⟨185, "DU/1997/741"⟩, ⟨195, "DU/1997/741"⟩, ⟨197, "DU/2003/717"⟩, ⟨201, "DU/1997/741"⟩, ⟨203, "DU/2002/1679"⟩, ⟨210, "DU/1997/741"⟩, ⟨214, "DU/2003/717"⟩, ⟨216, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_906

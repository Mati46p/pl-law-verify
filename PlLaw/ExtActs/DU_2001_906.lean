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
  | "DU/2002/329" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1994/414"⟩, ⟨8, "DU/1994/414"⟩, ⟨14, "DU/2010/675"⟩, ⟨19, "DU/1994/414"⟩, ⟨28, "DU/2001/627"⟩, ⟨29, "DU/2001/627"⟩, ⟨32, "DU/1994/414"⟩, ⟨33, "DU/1994/414"⟩, ⟨38, "DU/2010/675"⟩, ⟨39, "DU/1994/414"⟩, ⟨43, "DU/1999/412"⟩, ⟨43, "DU/1994/414"⟩, ⟨45, "DU/1985/60"⟩, ⟨60, "DU/2003/1568"⟩, ⟨61, "DU/2003/1568"⟩, ⟨70, "DU/2008/1227"⟩, ⟨92, "DU/1994/414"⟩, ⟨94, "DU/1994/414"⟩, ⟨95, "DU/2000/1321"⟩, ⟨98, "DU/2002/1204"⟩, ⟨108, "DU/2001/627"⟩, ⟨117, "DU/1997/741"⟩, ⟨130, "DU/2003/717"⟩, ⟨147, "DU/1999/412"⟩, ⟨149, "DU/2003/789"⟩, ⟨153, "DU/1995/78"⟩, ⟨155, "DU/2009/1240"⟩, ⟨165, "DU/1983/173"⟩, ⟨170, "DU/1997/741"⟩, ⟨180, "DU/1997/741"⟩, ⟨182, "DU/2003/717"⟩, ⟨186, "DU/1997/741"⟩, ⟨188, "DU/2002/1679"⟩, ⟨195, "DU/1997/741"⟩, ⟨200, "DU/2003/717"⟩, ⟨202, "DU/1994/414"⟩, ⟨205, "DU/2025/680"⟩, ⟨209, "DU/2024/1717"⟩, ⟨211, "DU/2024/1473"⟩, ⟨241, "DU/2002/329"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_906

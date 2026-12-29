import PlLaw.Ext

/-! DU/2005/757: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_757
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1953" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨87, "DU/1990/461"⟩, ⟨90, "DU/1971/114"⟩, ⟨91, "DU/1991/350"⟩, ⟨92, "DU/1994/214"⟩, ⟨93, "DU/1997/553"⟩, ⟨96, "DU/1997/602"⟩, ⟨99, "DU/1997/738"⟩, ⟨100, "DU/1997/740"⟩, ⟨107, "DU/2002/1112"⟩, ⟨123, "DU/2003/1176"⟩, ⟨126, "DU/2003/1953"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/1998/577"⟩, ⟨106, "DU/2000/960"⟩, ⟨115, "DU/2002/1180"⟩, ⟨116, "DU/2002/1671"⟩, ⟨119, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_757

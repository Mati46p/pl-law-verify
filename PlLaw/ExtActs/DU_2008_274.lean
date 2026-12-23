import PlLaw.Ext

/-! DU/2008/274: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_274
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/939"⟩, ⟨3, "DU/1998/887"⟩, ⟨4, "DU/1998/887"⟩, ⟨6, "DU/1991/24"⟩, ⟨7, "DU/2004/1207"⟩, ⟨9, "DU/1991/24"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/2004/1207"⟩, ⟨43, "DU/1998/887"⟩, ⟨48, "DU/1998/887"⟩, ⟨49, "DU/1998/887"⟩, ⟨52, "DU/1998/1118"⟩, ⟨53, "DU/1998/1118"⟩, ⟨61, "DU/1998/1118"⟩, ⟨67, "DU/1998/1118"⟩, ⟨84, "DU/1998/1118"⟩, ⟨99, "DU/1998/1118"⟩, ⟨104, "DU/1991/24"⟩, ⟨105, "DU/1998/1118"⟩, ⟨122, "DU/1998/1118"⟩, ⟨124, "DU/2004/1207"⟩, ⟨127, "DU/1991/24"⟩, ⟨128, "DU/1997/934"⟩, ⟨129, "DU/1998/1118"⟩, ⟨130, "DU/2004/1207"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_274

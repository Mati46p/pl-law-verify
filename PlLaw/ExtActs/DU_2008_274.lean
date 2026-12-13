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
  | "DU/1998/25" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2005/1202" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/939"⟩, ⟨4, "DU/1998/887"⟩, ⟨6, "DU/1991/24"⟩, ⟨7, "DU/2004/1207"⟩, ⟨7, "DU/2005/1202"⟩, ⟨7, "DU/2006/1119"⟩, ⟨9, "DU/1991/24"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/2004/1207"⟩, ⟨44, "DU/1998/887"⟩, ⟨48, "DU/1998/887"⟩, ⟨51, "DU/1998/1118"⟩, ⟨52, "DU/1998/1118"⟩, ⟨58, "DU/1998/1118"⟩, ⟨66, "DU/1998/1118"⟩, ⟨81, "DU/1998/1118"⟩, ⟨96, "DU/1998/1118"⟩, ⟨101, "DU/1991/24"⟩, ⟨102, "DU/1998/1118"⟩, ⟨119, "DU/1998/1118"⟩, ⟨121, "DU/2004/1207"⟩, ⟨124, "DU/1991/24"⟩, ⟨125, "DU/1997/934"⟩, ⟨126, "DU/1998/1118"⟩, ⟨127, "DU/2004/1207"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2002/665"⟩, ⟨4, "DU/2007/74"⟩, ⟨6, "DU/1998/25"⟩, ⟨48, "DU/2004/353"⟩, ⟨125, "DU/2004/1667"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_274

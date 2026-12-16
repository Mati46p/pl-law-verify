import PlLaw.Ext

/-! DU/2015/1217: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1217
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/2255"⟩, ⟨25, "DU/1990/179"⟩, ⟨25, "DU/2003/2255"⟩, ⟨26, "DU/1990/462"⟩, ⟨26, "DU/2003/2255"⟩, ⟨27, "DU/1991/24"⟩, ⟨39, "DU/1991/350"⟩, ⟨44, "DU/1991/400"⟩, ⟨45, "DU/1999/636"⟩, ⟨46, "DU/2003/2255"⟩, ⟨48, "DU/2003/2255"⟩, ⟨49, "DU/2002/676"⟩, ⟨49, "DU/2003/2255"⟩, ⟨52, "DU/2006/710"⟩, ⟨53, "DU/2006/708"⟩, ⟨54, "DU/2007/1378"⟩, ⟨61, "DU/2003/2255"⟩, ⟨62, "DU/2010/523"⟩, ⟨62, "DU/2003/2255"⟩, ⟨63, "DU/2011/235"⟩, ⟨98, "DU/1974/141"⟩, ⟨101, "DU/1990/179"⟩, ⟨101, "DU/1991/400"⟩, ⟨101, "DU/2002/676"⟩, ⟨101, "DU/2006/710"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2001/298"⟩, ⟨50, "DU/2003/1750"⟩, ⟨51, "DU/2004/1001"⟩, ⟨61, "DU/2009/1323"⟩, ⟨101, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1217

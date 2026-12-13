import PlLaw.Ext

/-! DU/2004/1252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/20" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1998/887"⟩, ⟨11, "DU/2004/593"⟩, ⟨11, "DU/1998/1118"⟩, ⟨20, "DU/2004/959"⟩, ⟨20, "DU/1997/628"⟩, ⟨86, "DU/1974/141"⟩, ⟨87, "DU/1991/350"⟩, ⟨91, "DU/2004/959"⟩, ⟨91, "DU/1997/628"⟩, ⟨92, "DU/2004/593"⟩, ⟨92, "DU/1998/1118"⟩, ⟨97, "DU/1999/932"⟩, ⟨98, "DU/2000/948"⟩, ⟨99, "DU/2001/1196"⟩, ⟨111, "DU/2003/1268"⟩, ⟨111, "DU/2004/959"⟩, ⟨154, "DU/2001/1793"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2004/1001"⟩, ⟨11, "DU/2004/353"⟩, ⟨11, "DU/2004/1001"⟩, ⟨20, "DU/2004/20"⟩, ⟨86, "DU/1998/94"⟩, ⟨87, "DU/2000/176"⟩, ⟨91, "DU/2004/20"⟩, ⟨92, "DU/2004/353"⟩, ⟨92, "DU/2004/1001"⟩, ⟨102, "DU/2003/391"⟩, ⟨121, "DU/2003/514"⟩, ⟨121, "DU/1995/1"⟩, ⟨130, "DU/1995/1"⟩, ⟨155, "DU/2003/514"⟩, ⟨155, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1252

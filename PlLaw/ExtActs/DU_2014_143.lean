import PlLaw.Ext

/-! DU/2014/143: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_143
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/1149" => .uchylony
  | "DU/2013/1422" => .uchylony
  | "DU/2013/1442" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/934"⟩, ⟨6, "DU/1997/934"⟩, ⟨10, "DU/1997/934"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/2006/1119"⟩, ⟨14, "DU/1998/887"⟩, ⟨20, "DU/1998/887"⟩, ⟨39, "DU/2002/1204"⟩, ⟨45, "DU/2002/1204"⟩, ⟨65, "DU/2002/1204"⟩, ⟨74, "DU/2002/1204"⟩, ⟨87, "DU/2002/1204"⟩, ⟨97, "DU/2002/1204"⟩, ⟨98, "DU/2002/1204"⟩, ⟨103, "DU/2002/1204"⟩, ⟨112, "DU/2002/1204"⟩, ⟨173, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2013/1442"⟩, ⟨12, "DU/2012/1149"⟩, ⟨39, "DU/2013/1422"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_143

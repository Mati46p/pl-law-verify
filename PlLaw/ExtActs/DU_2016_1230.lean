import PlLaw.Ext

/-! DU/2016/1230: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1230
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/2365" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/113" => .uchylony
  | "DU/2016/778" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/925" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2015/349"⟩, ⟨29, "DU/2016/904"⟩, ⟨29, "DU/2016/961"⟩, ⟨29, "DU/2003/717"⟩, ⟨42, "DU/2015/478"⟩, ⟨42, "DU/2015/2365"⟩, ⟨42, "DU/2016/925"⟩, ⟨53, "DU/2012/1529"⟩, ⟨55, "DU/2012/1529"⟩, ⟨90, "DU/2015/478"⟩, ⟨143, "DU/2012/1529"⟩, ⟨153, "DU/1964/93"⟩, ⟨154, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/2016/778"⟩, ⟨53, "DU/2016/113"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1230

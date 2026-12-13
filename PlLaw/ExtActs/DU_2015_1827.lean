import PlLaw.Ext

/-! DU/2015/1827: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1827
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/224" => .uchylony
  | "DU/2011/455" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1388" => .uchylony
  | "DU/2013/168" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2015/1132" => .obowiazujacy
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2011/455"⟩, ⟨11, "DU/2015/1132"⟩, ⟨11, "DU/1999/999"⟩, ⟨25, "DU/2012/1529"⟩, ⟨25, "DU/2010/1228"⟩, ⟨25, "DU/2015/21"⟩, ⟨25, "DU/2015/1224"⟩, ⟨25, "DU/2005/114"⟩, ⟨25, "DU/1974/141"⟩, ⟨25, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2011/224"⟩, ⟨25, "DU/2013/168"⟩, ⟨25, "DU/2014/1502"⟩, ⟨25, "DU/2013/1388"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1827

import PlLaw.Ext

/-! DU/2005/1411: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1411
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2004/1529" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1015" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1960/168"⟩, ⟨198, "DU/1964/93"⟩, ⟨329, "DU/2005/1015"⟩, ⟨422, "DU/1990/179"⟩, ⟨423, "DU/2004/2135"⟩, ⟨449, "DU/1997/554"⟩, ⟨449, "DU/1997/661"⟩, ⟨449, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨329, "DU/2004/1529"⟩, ⟨329, "DU/2001/1083"⟩, ⟨422, "DU/2002/58"⟩, ⟨449, "DU/1995/682"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1411

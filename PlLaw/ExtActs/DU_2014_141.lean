import PlLaw.Ext

/-! DU/2014/141: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_141
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2012/1112" => .uchylony
  | "DU/2012/1376" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1422" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/934"⟩, ⟨7, "DU/1997/934"⟩, ⟨45, "DU/2002/1204"⟩, ⟨63, "DU/1997/939"⟩, ⟨96, "DU/2003/535"⟩, ⟨99, "DU/2003/535"⟩, ⟨123, "DU/2000/1037"⟩, ⟨125, "DU/2000/1037"⟩, ⟨126, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/2013/1422"⟩, ⟨63, "DU/2012/1376"⟩, ⟨96, "DU/2012/1112"⟩, ⟨123, "DU/2013/1030"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_141

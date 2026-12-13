import PlLaw.Ext

/-! DU/2001/763: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_763
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1960/168"⟩, ⟨53, "DU/1994/535"⟩, ⟨53, "DU/1997/554"⟩, ⟨53, "DU/1997/731"⟩, ⟨53, "DU/1998/668"⟩, ⟨53, "DU/2000/1268"⟩, ⟨57, "DU/2000/136"⟩, ⟨57, "DU/2000/580"⟩, ⟨57, "DU/2001/474"⟩, ⟨57, "DU/2001/509"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨53, "DU/1999/95"⟩, ⟨57, "DU/1997/883"⟩, ⟨57, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_763

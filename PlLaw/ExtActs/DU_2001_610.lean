import PlLaw.Ext

/-! DU/2001/610: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_610
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/230"⟩, ⟨0, "DU/1984/184"⟩, ⟨0, "DU/1987/180"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/431"⟩, ⟨0, "DU/1991/419"⟩, ⟨0, "DU/1993/184"⟩, ⟨0, "DU/1996/593"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/732"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1268"⟩, ⟨57, "DU/1993/34"⟩, ⟨57, "DU/1995/335"⟩, ⟨57, "DU/1995/701"⟩, ⟨57, "DU/1996/496"⟩, ⟨57, "DU/1997/554"⟩, ⟨57, "DU/1997/770"⟩, ⟨57, "DU/1999/999"⟩, ⟨57, "DU/2000/356"⟩, ⟨57, "DU/2001/469"⟩, ⟨58, "DU/1982/230"⟩, ⟨60, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/321"⟩, ⟨57, "DU/2000/852"⟩, ⟨60, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_610

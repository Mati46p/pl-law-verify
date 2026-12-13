import PlLaw.Ext

/-! DU/2002/1068: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1068
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/904" => .uchylony
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2001/1800"⟩, ⟨17, "DU/2002/253"⟩, ⟨17, "DU/2002/676"⟩, ⟨35, "DU/1993/211"⟩, ⟨35, "DU/1996/496"⟩, ⟨35, "DU/1997/554"⟩, ⟨35, "DU/1998/668"⟩, ⟨35, "DU/2000/356"⟩, ⟨35, "DU/2000/1027"⟩, ⟨36, "DU/2001/1402"⟩, ⟨36, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2000/852"⟩, ⟨17, "DU/2001/1321"⟩, ⟨36, "DU/2000/904"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1068

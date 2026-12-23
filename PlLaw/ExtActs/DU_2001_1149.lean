import PlLaw.Ext

/-! DU/2001/1149: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1149
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1971/117" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1971/114"⟩, ⟨18, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨38, "DU/1997/555"⟩, ⟨45, "DU/1997/556"⟩, ⟨46, "DU/1997/602"⟩, ⟨50, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1971/116"⟩, ⟨5, "DU/1971/117"⟩, ⟨6, "DU/1971/118"⟩, ⟨10, "DU/1998/1014"⟩, ⟨17, "DU/1985/137"⟩, ⟨25, "DU/1990/180"⟩, ⟨34, "DU/1996/283"⟩, ⟨49, "DU/1997/680"⟩, ⟨51, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1149

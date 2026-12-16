import PlLaw.Ext

/-! DU/1998/872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/113" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/51" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/692" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1990/179"⟩, ⟨9, "DU/1991/400"⟩, ⟨16, "DU/1996/492"⟩, ⟨118, "DU/2000/136"⟩, ⟨212, "DU/2001/1084"⟩, ⟨213, "DU/2001/1084"⟩, ⟨216, "DU/2001/1084"⟩, ⟨248, "DU/1994/414"⟩, ⟨280, "DU/1991/425"⟩, ⟨307, "DU/1974/141"⟩, ⟨314, "DU/1974/141"⟩, ⟨320, "DU/1982/214"⟩, ⟨346, "DU/1960/168"⟩, ⟨366, "DU/1989/154"⟩, ⟨367, "DU/1989/155"⟩, ⟨368, "DU/1991/287"⟩, ⟨369, "DU/1994/323"⟩, ⟨370, "DU/1994/324"⟩, ⟨371, "DU/1995/480"⟩, ⟨372, "DU/1997/251"⟩, ⟨447, "DU/1990/191"⟩, ⟨448, "DU/1966/151"⟩, ⟨455, "DU/1989/163"⟩, ⟨456, "DU/1982/230"⟩, ⟨480, "DU/1990/95"⟩, ⟨500, "DU/1997/741"⟩, ⟨508, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨74, "DU/1995/692"⟩, ⟨321, "DU/1990/19"⟩, ⟨375, "DU/1996/405"⟩, ⟨414, "DU/1980/6"⟩, ⟨446, "DU/1995/692"⟩, ⟨459, "DU/1995/1"⟩, ⟨478, "DU/1991/408"⟩, ⟨510, "DU/1949/113"⟩, ⟨511, "DU/1964/51"⟩, ⟨512, "DU/1995/692"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_872

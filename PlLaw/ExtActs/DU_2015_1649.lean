import PlLaw.Ext

/-! DU/2015/1649: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1649
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨232, "DU/2012/1529"⟩, ⟨366, "DU/1966/151"⟩, ⟨368, "DU/1997/926"⟩, ⟨369, "DU/1991/24"⟩, ⟨380, "DU/1997/926"⟩, ⟨386, "DU/1995/702"⟩, ⟨392, "DU/1997/926"⟩, ⟨394, "DU/1997/776"⟩, ⟨398, "DU/1998/887"⟩, ⟨409, "DU/1999/930"⟩, ⟨410, "DU/2004/535"⟩, ⟨417, "DU/2004/622"⟩, ⟨420, "DU/1997/926"⟩, ⟨422, "DU/2006/1119"⟩, ⟨425, "DU/2006/1635"⟩, ⟨426, "DU/2009/11"⟩, ⟨426, "DU/2004/622"⟩, ⟨452, "DU/1991/350"⟩, ⟨453, "DU/1991/350"⟩, ⟨454, "DU/1991/350"⟩, ⟨465, "DU/1966/151"⟩, ⟨465, "DU/1995/702"⟩, ⟨465, "DU/1998/887"⟩, ⟨465, "DU/2009/11"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨370, "DU/1991/442"⟩, ⟨409, "DU/1991/442"⟩, ⟨421, "DU/2004/1807"⟩, ⟨439, "DU/1997/117"⟩, ⟨465, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1649

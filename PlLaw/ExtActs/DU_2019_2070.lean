import PlLaw.Ext

/-! DU/2019/2070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨207, "DU/1964/296"⟩, ⟨224, "DU/2011/887"⟩, ⟨243, "DU/2013/1289"⟩, ⟨244, "DU/1997/557"⟩, ⟨247, "DU/1997/939"⟩, ⟨247, "DU/1966/151"⟩, ⟨247, "DU/1964/296"⟩, ⟨248, "DU/1998/887"⟩, ⟨251, "DU/1998/1118"⟩, ⟨263, "DU/2002/1270"⟩, ⟨264, "DU/2004/622"⟩, ⟨265, "DU/1997/926"⟩, ⟨267, "DU/2012/855"⟩, ⟨268, "DU/1966/151"⟩, ⟨268, "DU/1964/296"⟩, ⟨270, "DU/2018/771"⟩, ⟨270, "DU/1964/296"⟩, ⟨271, "DU/2018/1668"⟩, ⟨274, "DU/2019/1553"⟩, ⟨331, "DU/1997/926"⟩, ⟨332, "DU/1997/776"⟩, ⟨357, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨243, "DU/1997/117"⟩, ⟨265, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2070

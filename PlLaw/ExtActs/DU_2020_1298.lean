import PlLaw.Ext

/-! DU/2020/1298: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1298
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2015/978"⟩, ⟨8, "DU/2003/535"⟩, ⟨15, "DU/2015/978"⟩, ⟨53, "DU/1994/591"⟩, ⟨73, "DU/1998/1118"⟩, ⟨90, "DU/2009/1240"⟩, ⟨98, "DU/2015/978"⟩, ⟨108, "DU/1964/296"⟩, ⟨111, "DU/1994/591"⟩, ⟨137, "DU/2012/1529"⟩, ⟨138, "DU/2005/565"⟩, ⟨142, "DU/2012/1529"⟩, ⟨154, "DU/2002/1270"⟩, ⟨157, "DU/1960/168"⟩, ⟨193, "DU/2004/1291"⟩, ⟨210, "DU/1966/151"⟩, ⟨211, "DU/1964/296"⟩, ⟨214, "DU/2015/978"⟩, ⟨266, "DU/2000/1037"⟩, ⟨266, "DU/2003/535"⟩, ⟨284, "DU/2015/978"⟩, ⟨351, "DU/2015/978"⟩, ⟨354, "DU/2015/978"⟩, ⟨355, "DU/2015/978"⟩, ⟨366, "DU/1960/168"⟩, ⟨382, "DU/2020/568"⟩, ⟨405, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1298

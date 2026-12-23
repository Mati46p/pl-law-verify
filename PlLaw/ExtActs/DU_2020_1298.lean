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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2015/978"⟩, ⟨7, "DU/2003/535"⟩, ⟨13, "DU/2015/978"⟩, ⟨51, "DU/1994/591"⟩, ⟨70, "DU/1998/1118"⟩, ⟨87, "DU/2009/1240"⟩, ⟨94, "DU/2015/978"⟩, ⟨104, "DU/1964/296"⟩, ⟨107, "DU/1994/591"⟩, ⟨133, "DU/2012/1529"⟩, ⟨134, "DU/2005/565"⟩, ⟨137, "DU/2012/1529"⟩, ⟨148, "DU/2002/1270"⟩, ⟨151, "DU/1960/168"⟩, ⟨186, "DU/2004/1291"⟩, ⟨203, "DU/1966/151"⟩, ⟨204, "DU/1964/296"⟩, ⟨207, "DU/2015/978"⟩, ⟨258, "DU/2000/1037"⟩, ⟨258, "DU/2003/535"⟩, ⟨276, "DU/2015/978"⟩, ⟨342, "DU/2015/978"⟩, ⟨345, "DU/2015/978"⟩, ⟨346, "DU/2015/978"⟩, ⟨357, "DU/1960/168"⟩, ⟨373, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1298

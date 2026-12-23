import PlLaw.Ext

/-! DU/2015/881: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_881
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1263" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1997/602"⟩, ⟨97, "DU/1960/168"⟩, ⟨107, "DU/2005/565"⟩, ⟨234, "DU/1995/439"⟩, ⟨234, "DU/2010/1228"⟩, ⟨263, "DU/2012/1529"⟩, ⟨281, "DU/2005/565"⟩, ⟨302, "DU/1994/163"⟩, ⟨415, "DU/2005/565"⟩, ⟨437, "DU/1994/163"⟩, ⟨473, "DU/2005/565"⟩, ⟨499, "DU/1994/163"⟩, ⟨606, "DU/2013/21"⟩, ⟨608, "DU/2001/627"⟩, ⟨691, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨756, "DU/2004/1263"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_881

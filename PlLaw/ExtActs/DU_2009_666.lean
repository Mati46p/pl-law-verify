import PlLaw.Ext

/-! DU/2009/666: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_666
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2004/1291"⟩, ⟨32, "DU/2013/21"⟩, ⟨33, "DU/2013/21"⟩, ⟨41, "DU/2013/21"⟩, ⟨52, "DU/2018/646"⟩, ⟨56, "DU/2015/1688"⟩, ⟨73, "DU/2013/21"⟩, ⟨147, "DU/2013/21"⟩, ⟨148, "DU/2013/21"⟩, ⟨189, "DU/2013/21"⟩, ⟨194, "DU/2013/21"⟩, ⟨204, "DU/2013/21"⟩, ⟨222, "DU/2013/21"⟩, ⟨226, "DU/1997/926"⟩, ⟨239, "DU/2013/21"⟩, ⟨245, "DU/1997/926"⟩, ⟨258, "DU/2003/717"⟩, ⟨273, "DU/2013/21"⟩, ⟨274, "DU/2013/21"⟩, ⟨275, "DU/1994/414"⟩, ⟨276, "DU/2013/21"⟩, ⟨296, "DU/1997/926"⟩, ⟨302, "DU/2013/21"⟩, ⟨307, "DU/2013/21"⟩, ⟨308, "DU/2015/1688"⟩, ⟨312, "DU/2013/21"⟩, ⟨335, "DU/2001/627"⟩, ⟨343, "DU/2013/21"⟩, ⟨344, "DU/2013/21"⟩, ⟨359, "DU/2013/21"⟩, ⟨378, "DU/2013/21"⟩, ⟨379, "DU/2013/21"⟩, ⟨427, "DU/2018/646"⟩, ⟨430, "DU/2013/21"⟩, ⟨496, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_666

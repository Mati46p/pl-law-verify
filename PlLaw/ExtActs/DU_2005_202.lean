import PlLaw.Ext

/-! DU/2005/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1997/602"⟩, ⟨17, "DU/1997/602"⟩, ⟨48, "DU/1997/602"⟩, ⟨48, "DU/2013/21"⟩, ⟨84, "DU/2013/21"⟩, ⟨92, "DU/2013/21"⟩, ⟨99, "DU/1997/926"⟩, ⟨108, "DU/2001/627"⟩, ⟨117, "DU/2009/666"⟩, ⟨118, "DU/2013/21"⟩, ⟨121, "DU/1997/602"⟩, ⟨122, "DU/1997/602"⟩, ⟨122, "DU/2007/859"⟩, ⟨141, "DU/1997/602"⟩, ⟨148, "DU/1997/602"⟩, ⟨159, "DU/1997/602"⟩, ⟨160, "DU/2013/21"⟩, ⟨161, "DU/2013/21"⟩, ⟨179, "DU/1997/926"⟩, ⟨181, "DU/2013/21"⟩, ⟨187, "DU/2005/565"⟩, ⟨192, "DU/2013/21"⟩, ⟨194, "DU/1997/602"⟩, ⟨204, "DU/2013/21"⟩, ⟨214, "DU/2013/21"⟩, ⟨221, "DU/2013/21"⟩, ⟨237, "DU/1989/163"⟩, ⟨238, "DU/2001/627"⟩, ⟨251, "DU/2013/21"⟩, ⟨284, "DU/2001/1148"⟩, ⟨294, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_202

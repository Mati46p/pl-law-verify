import PlLaw.Ext

/-! DU/2001/639: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_639
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2001/627"⟩, ⟨15, "DU/2013/21"⟩, ⟨22, "DU/2013/888"⟩, ⟨24, "DU/2013/21"⟩, ⟨25, "DU/2018/646"⟩, ⟨25, "DU/2001/508"⟩, ⟨35, "DU/2013/21"⟩, ⟨48, "DU/1996/55"⟩, ⟨76, "DU/2013/21"⟩, ⟨77, "DU/2013/21"⟩, ⟨82, "DU/2013/21"⟩, ⟨97, "DU/2001/25"⟩, ⟨110, "DU/1997/926"⟩, ⟨114, "DU/2013/21"⟩, ⟨143, "DU/1997/926"⟩, ⟨148, "DU/2013/21"⟩, ⟨156, "DU/2013/21"⟩, ⟨183, "DU/2013/21"⟩, ⟨214, "DU/2013/21"⟩, ⟨217, "DU/2013/21"⟩, ⟨226, "DU/2013/21"⟩, ⟨227, "DU/2013/21"⟩, ⟨247, "DU/2013/21"⟩, ⟨248, "DU/2013/21"⟩, ⟨280, "DU/2013/21"⟩, ⟨282, "DU/1997/926"⟩, ⟨311, "DU/2013/21"⟩, ⟨320, "DU/1997/926"⟩, ⟨348, "DU/2001/1148"⟩, ⟨376, "DU/1960/168"⟩, ⟨377, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_639

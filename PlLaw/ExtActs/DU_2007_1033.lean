import PlLaw.Ext

/-! DU/2007/1033: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1033
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2004/876" => .uchylony
  | "DU/2004/898" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2103" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/858" => .uchylony
  | "DU/2006/902" => .uchylony
  | "DU/2007/541" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨220, "DU/1994/414"⟩, ⟨310, "DU/1997/926"⟩, ⟨368, "DU/2001/25"⟩, ⟨369, "DU/2001/627"⟩, ⟨370, "DU/2001/747"⟩, ⟨372, "DU/2007/541"⟩, ⟨388, "DU/2005/1399"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨220, "DU/2006/1118"⟩, ⟨306, "DU/2001/1050"⟩, ⟨310, "DU/2005/60"⟩, ⟨369, "DU/2006/902"⟩, ⟨370, "DU/2006/858"⟩, ⟨371, "DU/2005/2019"⟩, ⟨371, "DU/2001/1229"⟩, ⟨372, "DU/2004/898"⟩, ⟨388, "DU/2000/991"⟩, ⟨388, "DU/2004/876"⟩, ⟨388, "DU/2005/2103"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1033

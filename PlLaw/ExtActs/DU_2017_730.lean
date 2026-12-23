import PlLaw.Ext

/-! DU/2017/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨105, "DU/2013/21"⟩, ⟨114, "DU/1990/95"⟩, ⟨118, "DU/1990/95"⟩, ⟨119, "DU/2006/1658"⟩, ⟨122, "DU/1990/95"⟩, ⟨133, "DU/1990/95"⟩, ⟨150, "DU/1997/43"⟩, ⟨153, "DU/1998/576"⟩, ⟨156, "DU/1989/104"⟩, ⟨161, "DU/2009/1240"⟩, ⟨182, "DU/1998/576"⟩, ⟨251, "DU/1998/576"⟩, ⟨274, "DU/1998/576"⟩, ⟨275, "DU/1997/679"⟩, ⟨310, "DU/2009/1240"⟩, ⟨329, "DU/2001/627"⟩, ⟨334, "DU/2024/1572"⟩, ⟨337, "DU/2024/1572"⟩, ⟨343, "DU/2024/1572"⟩, ⟨344, "DU/2024/1572"⟩, ⟨345, "DU/2024/1572"⟩, ⟨348, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨342, "DU/2003/1966"⟩, ⟨356, "DU/2003/1966"⟩, ⟨357, "DU/2015/1890"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_730

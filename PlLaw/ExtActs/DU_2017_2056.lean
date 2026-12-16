import PlLaw.Ext

/-! DU/2017/2056: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2056
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/888"⟩, ⟨48, "DU/2013/21"⟩, ⟨71, "DU/2013/21"⟩, ⟨74, "DU/1991/350"⟩, ⟨76, "DU/2013/888"⟩, ⟨77, "DU/1992/86"⟩, ⟨79, "DU/2013/888"⟩, ⟨80, "DU/1996/622"⟩, ⟨89, "DU/2001/25"⟩, ⟨89, "DU/2013/888"⟩, ⟨90, "DU/2001/627"⟩, ⟨91, "DU/2001/639"⟩, ⟨98, "DU/2013/21"⟩, ⟨100, "DU/2013/888"⟩, ⟨107, "DU/2013/888"⟩, ⟨109, "DU/2013/888"⟩, ⟨112, "DU/2015/1688"⟩, ⟨114, "DU/1960/168"⟩, ⟨132, "DU/2001/1381"⟩, ⟨140, "DU/1991/350"⟩, ⟨140, "DU/2001/25"⟩, ⟨140, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2056

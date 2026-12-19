import PlLaw.Ext

/-! DU/2019/1403: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1403
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2017/2422" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨27, "DU/1996/622"⟩, ⟨100, "DU/1960/168"⟩, ⟨109, "DU/1996/622"⟩, ⟨122, "DU/2001/627"⟩, ⟨123, "DU/2013/21"⟩, ⟨124, "DU/2013/21"⟩, ⟨125, "DU/2013/21"⟩, ⟨126, "DU/2001/639"⟩, ⟨136, "DU/2009/666"⟩, ⟨142, "DU/2013/21"⟩, ⟨153, "DU/2013/21"⟩, ⟨156, "DU/2013/888"⟩, ⟨158, "DU/2013/21"⟩, ⟨170, "DU/2015/1688"⟩, ⟨191, "DU/2017/2422"⟩, ⟨197, "DU/2019/60"⟩, ⟨233, "DU/1996/622"⟩, ⟨233, "DU/2009/666"⟩, ⟨233, "DU/2017/2422"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1403

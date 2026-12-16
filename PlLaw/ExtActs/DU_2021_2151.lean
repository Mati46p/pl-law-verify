import PlLaw.Ext

/-! DU/2021/2151: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2151
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2021/2151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨66, "DU/2009/666"⟩, ⟨113, "DU/1996/622"⟩, ⟨150, "DU/2009/666"⟩, ⟨153, "DU/2011/322"⟩, ⟨156, "DU/2013/888"⟩, ⟨212, "DU/2013/21"⟩, ⟨219, "DU/2015/1688"⟩, ⟨224, "DU/2019/1403"⟩, ⟨234, "DU/2019/1579"⟩, ⟨267, "DU/2021/2151"⟩, ⟨271, "DU/2021/2151"⟩, ⟨271, "DU/2001/1381"⟩, ⟨273, "DU/1996/622"⟩, ⟨273, "DU/2013/888"⟩, ⟨273, "DU/2019/1579"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2151

import PlLaw.Ext

/-! DU/1997/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1991/493"⟩, ⟨64, "DU/1998/1016"⟩, ⟨116, "DU/2007/1280"⟩, ⟨141, "DU/1991/493"⟩, ⟨204, "DU/2003/1568"⟩, ⟨206, "DU/2017/1086"⟩, ⟨207, "DU/2017/1086"⟩, ⟨212, "DU/2021/1641"⟩, ⟨214, "DU/2005/565"⟩, ⟨233, "DU/2003/1568"⟩, ⟨233, "DU/2017/1086"⟩, ⟨234, "DU/2003/1568"⟩, ⟨238, "DU/2003/1568"⟩, ⟨254, "DU/1991/493"⟩, ⟨274, "DU/1960/168"⟩, ⟨378, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨346, "DU/1985/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_24

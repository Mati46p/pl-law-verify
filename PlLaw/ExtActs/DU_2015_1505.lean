import PlLaw.Ext

/-! DU/2015/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1238" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨1, "DU/1991/351"⟩, ⟨17, "DU/1991/400"⟩, ⟨29, "DU/1991/493"⟩, ⟨36, "DU/1997/24"⟩, ⟨41, "DU/1997/740"⟩, ⟨60, "DU/1999/549"⟩, ⟨66, "DU/2001/508"⟩, ⟨70, "DU/2000/1099"⟩, ⟨110, "DU/2001/18"⟩, ⟨117, "DU/2001/44"⟩, ⟨144, "DU/2001/509"⟩, ⟨181, "DU/2003/1568"⟩, ⟨185, "DU/2004/2702"⟩, ⟨194, "DU/2005/1538"⟩, ⟨218, "DU/2006/1119"⟩, ⟨219, "DU/2011/981"⟩, ⟨243, "DU/2013/1238"⟩, ⟨259, "DU/1994/591"⟩, ⟨262, "DU/1994/591"⟩, ⟨319, "DU/2013/1238"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1505

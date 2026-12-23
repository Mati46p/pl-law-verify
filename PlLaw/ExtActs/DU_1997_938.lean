import PlLaw.Ext

/-! DU/1997/938: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_938
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2015/1513"⟩, ⟨17, "DU/2015/1513"⟩, ⟨60, "DU/1974/141"⟩, ⟨157, "DU/2005/1538"⟩, ⟨167, "DU/2015/1513"⟩, ⟨192, "DU/2015/1513"⟩, ⟨193, "DU/2015/1513"⟩, ⟨194, "DU/2015/1513"⟩, ⟨229, "DU/2016/996"⟩, ⟨252, "DU/1997/939"⟩, ⟨254, "DU/2016/996"⟩, ⟨255, "DU/2012/855"⟩, ⟨259, "DU/1982/147"⟩, ⟨259, "DU/1996/703"⟩, ⟨278, "DU/1964/93"⟩, ⟨300, "DU/2015/1513"⟩, ⟨304, "DU/2000/718"⟩, ⟨305, "DU/1997/939"⟩, ⟨315, "DU/1964/296"⟩, ⟨349, "DU/2001/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨371, "DU/1989/22"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_938

import PlLaw.Ext

/-! DU/2015/1595: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1595
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2013/1150" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/851" => .uchylony
  | "DU/2015/133" => .uchylony
  | "DU/2015/699" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨30, "DU/1991/350"⟩, ⟨35, "DU/1992/86"⟩, ⟨40, "DU/1998/930"⟩, ⟨45, "DU/2001/1070"⟩, ⟨50, "DU/2005/1398"⟩, ⟨62, "DU/2015/699"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/101"⟩, ⟨30, "DU/2012/361"⟩, ⟨35, "DU/2014/851"⟩, ⟨45, "DU/2015/133"⟩, ⟨49, "DU/2013/1150"⟩, ⟨49, "DU/2005/1417"⟩, ⟨50, "DU/2014/1025"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1595

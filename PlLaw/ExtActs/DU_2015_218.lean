import PlLaw.Ext

/-! DU/2015/218: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_218
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2003/363" => .obowiazujacy
  | "DU/2004/1267" => .uchylony
  | "DU/2011/1376" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2013/707" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2014/1619" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2014/993" => .obowiazujacy
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/87" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨54, "DU/2015/87"⟩, ⟨54, "DU/2015/211"⟩, ⟨54, "DU/1966/151"⟩, ⟨57, "DU/1982/147"⟩, ⟨72, "DU/2014/993"⟩, ⟨72, "DU/2014/1585"⟩, ⟨72, "DU/1991/91"⟩, ⟨81, "DU/1997/776"⟩, ⟨87, "DU/2003/363"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/101"⟩, ⟨54, "DU/2014/1619"⟩, ⟨57, "DU/2013/707"⟩, ⟨72, "DU/2014/164"⟩, ⟨80, "DU/2004/1267"⟩, ⟨81, "DU/2011/721"⟩, ⟨82, "DU/2011/1376"⟩, ⟨82, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_218

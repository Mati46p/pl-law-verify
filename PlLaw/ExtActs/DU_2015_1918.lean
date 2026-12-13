import PlLaw.Ext

/-! DU/2015/1918: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1918
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2012/95" => .obowiazujacy
  | "DU/2013/1245" => .obowiazujacy
  | "DU/2014/1645" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1482" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2015/636" => .uchylony
  | "DU/2015/876" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨129, "DU/2001/1381"⟩, ⟨130, "DU/2014/1662"⟩, ⟨130, "DU/2015/1223"⟩, ⟨130, "DU/2002/1360"⟩, ⟨131, "DU/2004/287"⟩, ⟨132, "DU/2011/451"⟩, ⟨132, "DU/2012/95"⟩, ⟨132, "DU/2013/1245"⟩, ⟨139, "DU/2011/654"⟩, ⟨140, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/876"⟩, ⟨0, "DU/2010/679"⟩, ⟨129, "DU/2008/271"⟩, ⟨130, "DU/2014/1645"⟩, ⟨131, "DU/2015/1482"⟩, ⟨139, "DU/2015/618"⟩, ⟨140, "DU/2015/636"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1918

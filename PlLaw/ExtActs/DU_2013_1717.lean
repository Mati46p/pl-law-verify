import PlLaw.Ext

/-! DU/2013/1717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/398" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/931" => .uchylony
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1440" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/1623" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/235" => .uchylony
  | "DU/2013/262" => .uchylony
  | "DU/2013/290" => .uchylony
  | "DU/2013/666" => .uchylony
  | "DU/2013/667" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | "DU/2013/989" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨10, "DU/1994/36"⟩, ⟨13, "DU/2013/675"⟩, ⟨13, "DU/2013/1623"⟩, ⟨13, "DU/1994/214"⟩, ⟨16, "DU/2013/1289"⟩, ⟨16, "DU/1997/934"⟩, ⟨79, "DU/2013/1623"⟩, ⟨79, "DU/2013/1650"⟩, ⟨79, "DU/1998/887"⟩, ⟨144, "DU/1998/1118"⟩, ⟨160, "DU/2003/1153"⟩, ⟨163, "DU/2004/1205"⟩, ⟨167, "DU/2008/1507"⟩, ⟨196, "DU/2011/398"⟩, ⟨196, "DU/2011/1175"⟩, ⟨199, "DU/2005/565"⟩, ⟨203, "DU/2012/1529"⟩, ⟨275, "DU/1994/627"⟩, ⟨305, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/361"⟩, ⟨10, "DU/2013/666"⟩, ⟨13, "DU/2013/667"⟩, ⟨16, "DU/2013/989"⟩, ⟨79, "DU/2013/1442"⟩, ⟨144, "DU/2013/1440"⟩, ⟨160, "DU/2013/290"⟩, ⟨199, "DU/2013/262"⟩, ⟨199, "DU/2013/235"⟩, ⟨199, "DU/2001/1450"⟩, ⟨275, "DU/2012/931"⟩, ⟨305, "DU/2011/397"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1717

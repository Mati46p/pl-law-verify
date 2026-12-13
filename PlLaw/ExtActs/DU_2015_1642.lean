import PlLaw.Ext

/-! DU/2015/1642: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1642
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/179" => .uchylony
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/1014" => .obowiazujacy
  | "DU/2013/1235" => .uchylony
  | "DU/2013/1409" => .uchylony
  | "DU/2013/934" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/1590" => .obowiazujacy
  | "DU/2015/469" => .uchylony
  | "DU/2015/611" => .uchylony
  | "DU/2015/990" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1014"⟩, ⟨0, "DU/1991/131"⟩, ⟨78, "DU/1990/462"⟩, ⟨84, "DU/1994/414"⟩, ⟨89, "DU/1995/31"⟩, ⟨90, "DU/2015/1569"⟩, ⟨90, "DU/1997/44"⟩, ⟨91, "DU/2015/1590"⟩, ⟨94, "DU/2008/1227"⟩, ⟨107, "DU/2011/1240"⟩, ⟨107, "DU/2015/779"⟩, ⟨108, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/934"⟩, ⟨78, "DU/2014/1402"⟩, ⟨84, "DU/2013/1409"⟩, ⟨90, "DU/2010/179"⟩, ⟨91, "DU/2015/469"⟩, ⟨91, "DU/2001/1229"⟩, ⟨94, "DU/2013/1235"⟩, ⟨102, "DU/2015/990"⟩, ⟨102, "DU/2009/1323"⟩, ⟨108, "DU/2015/611"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1642

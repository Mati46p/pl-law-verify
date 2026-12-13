import PlLaw.Ext

/-! DU/2016/1961: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1961
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2014/1577" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/594" => .uchylony
  | "DU/2016/1077" => .uchylony
  | "DU/2016/1604" => .uchylony
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨7, "DU/1997/943"⟩, ⟨8, "DU/1998/930"⟩, ⟨14, "DU/2016/1948"⟩, ⟨14, "DU/2001/44"⟩, ⟨21, "DU/2016/1948"⟩, ⟨21, "DU/2004/287"⟩, ⟨42, "DU/2015/1893"⟩, ⟨42, "DU/2016/1605"⟩, ⟨42, "DU/2006/127"⟩, ⟨68, "DU/2006/1225"⟩, ⟨95, "DU/2006/1225"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/361"⟩, ⟨7, "DU/2016/543"⟩, ⟨14, "DU/2016/1604"⟩, ⟨21, "DU/2016/1077"⟩, ⟨42, "DU/2014/1577"⟩, ⟨68, "DU/2015/594"⟩, ⟨95, "DU/2015/594"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1961

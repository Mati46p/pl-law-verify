import PlLaw.Ext

/-! DU/2016/1182: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1182
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1800" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/139" => .uchylony
  | "DU/2015/1590" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/1651" => .uchylony
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1755" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1936" => .obowiazujacy
  | "DU/2015/1989" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/2295" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/469" => .uchylony
  | "DU/2015/880" => .uchylony
  | "DU/2016/1113" => .uchylony
  | "DU/2016/352" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2015/349"⟩, ⟨23, "DU/2015/1590"⟩, ⟨23, "DU/2015/1642"⟩, ⟨23, "DU/2015/2295"⟩, ⟨57, "DU/2012/1529"⟩, ⟨59, "DU/2012/1529"⟩, ⟨102, "DU/2015/1045"⟩, ⟨102, "DU/2015/1777"⟩, ⟨102, "DU/2015/2281"⟩, ⟨102, "DU/2016/903"⟩, ⟨102, "DU/2010/675"⟩, ⟨105, "DU/2015/1893"⟩, ⟨105, "DU/2001/747"⟩, ⟨106, "DU/2015/1688"⟩, ⟨106, "DU/2015/1936"⟩, ⟨106, "DU/2016/422"⟩, ⟨106, "DU/2004/880"⟩, ⟨196, "DU/2015/1755"⟩, ⟨243, "DU/2012/1529"⟩, ⟨255, "DU/1964/93"⟩, ⟨256, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2015/469"⟩, ⟨23, "DU/2016/352"⟩, ⟨23, "DU/2001/1229"⟩, ⟨57, "DU/2016/1113"⟩, ⟨89, "DU/2001/1229"⟩, ⟨102, "DU/2015/880"⟩, ⟨105, "DU/2015/139"⟩, ⟨106, "DU/2015/1651"⟩, ⟨134, "DU/2014/1800"⟩, ⟨134, "DU/2001/1229"⟩, ⟨137, "DU/2015/1989"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1182

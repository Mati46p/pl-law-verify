import PlLaw.Ext

/-! DU/2016/2074: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2074
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2006/1584" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1375" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/924" => .uchylony
  | "DU/2015/1064" => .uchylony
  | "DU/2015/1241" => .uchylony
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1635" => .obowiazujacy
  | "DU/2016/1157" => .uchylony
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1474" => .uchylony
  | "DU/2016/1510" => .uchylony
  | "DU/2016/1511" => .uchylony
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/2072" => .obowiazujacy
  | "DU/2016/2073" => .obowiazujacy
  | "DU/2016/293" => .uchylony
  | "DU/2016/394" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2072"⟩, ⟨3, "DU/2016/2073"⟩, ⟨5, "DU/1982/214"⟩, ⟨8, "DU/1996/350"⟩, ⟨9, "DU/2015/1485"⟩, ⟨9, "DU/1997/604"⟩, ⟨10, "DU/2008/1458"⟩, ⟨10, "DU/2009/1375"⟩, ⟨10, "DU/2010/1228"⟩, ⟨10, "DU/2015/1635"⟩, ⟨10, "DU/2016/1202"⟩, ⟨10, "DU/1997/679"⟩, ⟨14, "DU/2016/178"⟩, ⟨14, "DU/2016/394"⟩, ⟨14, "DU/1998/1125"⟩, ⟨40, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2016/1157"⟩, ⟨5, "DU/2016/1511"⟩, ⟨8, "DU/2016/1510"⟩, ⟨9, "DU/2011/924"⟩, ⟨9, "DU/2015/1064"⟩, ⟨9, "DU/2016/1157"⟩, ⟨10, "DU/2006/1584"⟩, ⟨14, "DU/2015/1241"⟩, ⟨40, "DU/2016/1474"⟩, ⟨72, "DU/2016/293"⟩, ⟨72, "DU/2015/1064"⟩, ⟨72, "DU/2016/1157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2074

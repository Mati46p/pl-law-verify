import PlLaw.Ext

/-! DU/2016/1823: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1823
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2014/915" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1964/93"⟩, ⟨8, "DU/1964/93"⟩, ⟨29, "DU/2014/827"⟩, ⟨232, "DU/1964/296"⟩, ⟨237, "DU/1997/348"⟩, ⟨242, "DU/2016/1823"⟩, ⟨242, "DU/1960/168"⟩, ⟨243, "DU/2001/25"⟩, ⟨255, "DU/2016/1823"⟩, ⟨255, "DU/1964/296"⟩, ⟨256, "DU/2003/789"⟩, ⟨261, "DU/2016/1823"⟩, ⟨264, "DU/2016/1823"⟩, ⟨265, "DU/2006/1119"⟩, ⟨267, "DU/1964/296"⟩, ⟨268, "DU/2016/1823"⟩, ⟨269, "DU/2007/331"⟩, ⟨270, "DU/2016/1823"⟩, ⟨272, "DU/2007/1206"⟩, ⟨273, "DU/2012/1529"⟩, ⟨275, "DU/2016/1823"⟩, ⟨276, "DU/2014/915"⟩, ⟨277, "DU/2014/827"⟩, ⟨283, "DU/2015/1348"⟩, ⟨285, "DU/2016/1823"⟩, ⟨286, "DU/2016/1823"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨262, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1823

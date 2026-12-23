import PlLaw.Ext

/-! DU/2015/349: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_349
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨73, "DU/1960/168"⟩, ⟨157, "DU/2009/1240"⟩, ⟨168, "DU/2002/1270"⟩, ⟨170, "DU/2002/1270"⟩, ⟨191, "DU/1960/168"⟩, ⟨204, "DU/1960/168"⟩, ⟨206, "DU/1960/168"⟩, ⟨210, "DU/1960/168"⟩, ⟨226, "DU/1960/168"⟩, ⟨240, "DU/1960/168"⟩, ⟨253, "DU/2005/565"⟩, ⟨254, "DU/2005/565"⟩, ⟨262, "DU/1960/168"⟩, ⟨265, "DU/2019/2019"⟩, ⟨277, "DU/2002/1270"⟩, ⟨294, "DU/1964/93"⟩, ⟨303, "DU/2010/618"⟩, ⟨305, "DU/2020/2320"⟩, ⟨306, "DU/2012/1529"⟩, ⟨345, "DU/2022/2727"⟩, ⟨347, "DU/2020/2320"⟩, ⟨348, "DU/2020/2320"⟩, ⟨349, "DU/2020/2320"⟩, ⟨354, "DU/2004/76"⟩, ⟨380, "DU/2008/634"⟩, ⟨662, "DU/2002/1270"⟩, ⟨674, "DU/2002/1270"⟩, ⟨680, "DU/1960/168"⟩, ⟨714, "DU/2008/1570"⟩, ⟨715, "DU/2008/1570"⟩, ⟨719, "DU/2020/374"⟩, ⟨722, "DU/2007/427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨176, "DU/2015/308"⟩, ⟨437, "DU/2015/308"⟩, ⟨438, "DU/2015/308"⟩, ⟨440, "DU/2015/308"⟩, ⟨728, "DU/2015/308"⟩, ⟨729, "DU/2015/308"⟩, ⟨731, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_349

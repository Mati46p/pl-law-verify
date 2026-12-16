import PlLaw.Ext

/-! DU/2017/819: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_819
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2016/1823"⟩, ⟨11, "DU/2014/1585"⟩, ⟨15, "DU/1994/414"⟩, ⟨21, "DU/1997/939"⟩, ⟨27, "DU/1964/93"⟩, ⟨28, "DU/1997/939"⟩, ⟨36, "DU/1964/93"⟩, ⟨38, "DU/1997/939"⟩, ⟨39, "DU/1997/939"⟩, ⟨40, "DU/1997/939"⟩, ⟨41, "DU/1997/939"⟩, ⟨45, "DU/1964/93"⟩, ⟨49, "DU/1974/141"⟩, ⟨50, "DU/1974/141"⟩, ⟨54, "DU/1964/93"⟩, ⟨60, "DU/1994/591"⟩, ⟨69, "DU/2014/827"⟩, ⟨72, "DU/1997/741"⟩, ⟨137, "DU/2015/1348"⟩, ⟨150, "DU/1964/93"⟩, ⟨202, "DU/1997/939"⟩, ⟨207, "DU/1994/414"⟩, ⟨209, "DU/1997/741"⟩, ⟨240, "DU/1997/939"⟩, ⟨274, "DU/2015/1925"⟩, ⟨275, "DU/2015/1925"⟩, ⟨290, "DU/1964/93"⟩, ⟨292, "DU/2003/535"⟩, ⟨318, "DU/1964/93"⟩, ⟨323, "DU/2012/1529"⟩, ⟨323, "DU/2020/2320"⟩, ⟨394, "DU/1998/1118"⟩, ⟨415, "DU/1998/1118"⟩, ⟨467, "DU/2011/715"⟩, ⟨472, "DU/2011/715"⟩, ⟨512, "DU/2011/715"⟩, ⟨514, "DU/2011/715"⟩, ⟨520, "DU/2011/715"⟩, ⟨522, "DU/2011/715"⟩, ⟨599, "DU/1960/168"⟩, ⟨622, "DU/2005/565"⟩, ⟨634, "DU/1966/151"⟩, ⟨638, "DU/2005/565"⟩, ⟨691, "DU/2017/819"⟩, ⟨695, "DU/2017/819"⟩, ⟨697, "DU/2017/819"⟩, ⟨702, "DU/2017/819"⟩, ⟨719, "DU/2017/819"⟩, ⟨739, "DU/2025/146"⟩, ⟨739, "DU/2022/2339"⟩, ⟨739, "DU/2011/715"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_819

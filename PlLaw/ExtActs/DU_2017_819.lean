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
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2016/1823"⟩, ⟨11, "DU/2014/1585"⟩, ⟨15, "DU/1994/414"⟩, ⟨21, "DU/1997/939"⟩, ⟨26, "DU/1964/93"⟩, ⟨27, "DU/1997/939"⟩, ⟨34, "DU/1964/93"⟩, ⟨36, "DU/1997/939"⟩, ⟨37, "DU/1997/939"⟩, ⟨38, "DU/1997/939"⟩, ⟨39, "DU/1997/939"⟩, ⟨42, "DU/1964/93"⟩, ⟨46, "DU/1974/141"⟩, ⟨47, "DU/1974/141"⟩, ⟨51, "DU/1964/93"⟩, ⟨57, "DU/1994/591"⟩, ⟨66, "DU/2014/827"⟩, ⟨69, "DU/1997/741"⟩, ⟨135, "DU/2015/1348"⟩, ⟨151, "DU/1964/93"⟩, ⟨203, "DU/1997/939"⟩, ⟨208, "DU/1994/414"⟩, ⟨209, "DU/1997/741"⟩, ⟨210, "DU/1997/741"⟩, ⟨241, "DU/1997/939"⟩, ⟨275, "DU/2015/1925"⟩, ⟨276, "DU/2015/1925"⟩, ⟨277, "DU/2015/1925"⟩, ⟨291, "DU/1964/93"⟩, ⟨293, "DU/2003/535"⟩, ⟨319, "DU/1964/93"⟩, ⟨324, "DU/2012/1529"⟩, ⟨324, "DU/2020/2320"⟩, ⟨395, "DU/1998/1118"⟩, ⟨416, "DU/1998/1118"⟩, ⟨468, "DU/2011/715"⟩, ⟨473, "DU/2011/715"⟩, ⟨512, "DU/2011/715"⟩, ⟨514, "DU/2011/715"⟩, ⟨521, "DU/2011/715"⟩, ⟨523, "DU/2011/715"⟩, ⟨601, "DU/1960/168"⟩, ⟨624, "DU/2005/565"⟩, ⟨636, "DU/1966/151"⟩, ⟨639, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_819

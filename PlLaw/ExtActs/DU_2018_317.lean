import PlLaw.Ext

/-! DU/2018/317: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_317
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/602"⟩, ⟨7, "DU/2009/1070"⟩, ⟨10, "DU/2001/43"⟩, ⟨10, "DU/2001/1545"⟩, ⟨13, "DU/1997/602"⟩, ⟨19, "DU/1997/348"⟩, ⟨20, "DU/1997/348"⟩, ⟨22, "DU/1997/602"⟩, ⟨25, "DU/1997/602"⟩, ⟨26, "DU/1997/602"⟩, ⟨27, "DU/1997/602"⟩, ⟨30, "DU/1997/602"⟩, ⟨32, "DU/2011/1367"⟩, ⟨41, "DU/2006/1200"⟩, ⟨42, "DU/2006/1200"⟩, ⟨46, "DU/1997/348"⟩, ⟨49, "DU/1997/348"⟩, ⟨51, "DU/1997/348"⟩, ⟨52, "DU/1997/348"⟩, ⟨53, "DU/2019/2019"⟩, ⟨66, "DU/1997/348"⟩, ⟨72, "DU/1985/60"⟩, ⟨86, "DU/1997/348"⟩, ⟨89, "DU/1997/348"⟩, ⟨90, "DU/1997/348"⟩, ⟨91, "DU/1997/348"⟩, ⟨92, "DU/1997/348"⟩, ⟨94, "DU/2021/2269"⟩, ⟨102, "DU/1964/93"⟩, ⟨107, "DU/1997/602"⟩, ⟨111, "DU/1997/348"⟩, ⟨113, "DU/1997/741"⟩, ⟨130, "DU/2003/1568"⟩, ⟨131, "DU/2018/646"⟩, ⟨139, "DU/2003/1568"⟩, ⟨150, "DU/1997/348"⟩, ⟨151, "DU/2003/1568"⟩, ⟨152, "DU/2001/27"⟩, ⟨157, "DU/1994/414"⟩, ⟨211, "DU/1997/348"⟩, ⟨212, "DU/1997/348"⟩, ⟨226, "DU/1997/348"⟩, ⟨228, "DU/2016/1920"⟩, ⟨229, "DU/1997/348"⟩, ⟨356, "DU/2018/646"⟩, ⟨357, "DU/1994/163"⟩, ⟨359, "DU/1960/168"⟩, ⟨360, "DU/1960/168"⟩, ⟨369, "DU/1994/414"⟩, ⟨370, "DU/1994/414"⟩, ⟨380, "DU/1997/602"⟩, ⟨384, "DU/1997/602"⟩, ⟨391, "DU/1997/602"⟩, ⟨395, "DU/2011/13"⟩, ⟨396, "DU/2011/13"⟩, ⟨397, "DU/2011/13"⟩, ⟨403, "DU/1997/602"⟩, ⟨404, "DU/2011/13"⟩, ⟨406, "DU/1997/602"⟩, ⟨424, "DU/2001/627"⟩, ⟨425, "DU/2001/627"⟩, ⟨434, "DU/1997/602"⟩, ⟨441, "DU/1997/602"⟩, ⟨442, "DU/1997/602"⟩, ⟨461, "DU/2004/880"⟩, ⟨462, "DU/1997/602"⟩, ⟨470, "DU/1994/414"⟩, ⟨478, "DU/1997/602"⟩, ⟨548, "DU/1995/439"⟩, ⟨651, "DU/1997/348"⟩, ⟨663, "DU/1997/741"⟩, ⟨665, "DU/1997/602"⟩, ⟨684, "DU/2019/2019"⟩, ⟨686, "DU/2019/2019"⟩, ⟨688, "DU/2019/2019"⟩, ⟨729, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨382, "DU/2001/1403"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_317

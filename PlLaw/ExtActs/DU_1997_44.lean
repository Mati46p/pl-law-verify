import PlLaw.Ext

/-! DU/1997/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/222"⟩, ⟨23, "DU/1991/131"⟩, ⟨30, "DU/2015/222"⟩, ⟨51, "DU/1989/163"⟩, ⟨53, "DU/2016/1920"⟩, ⟨53, "DU/2009/100"⟩, ⟨58, "DU/2006/1658"⟩, ⟨68, "DU/1994/414"⟩, ⟨68, "DU/1994/388"⟩, ⟨70, "DU/1989/163"⟩, ⟨106, "DU/2005/1538"⟩, ⟨110, "DU/1997/348"⟩, ⟨111, "DU/1997/348"⟩, ⟨112, "DU/2010/404"⟩, ⟨113, "DU/1964/93"⟩, ⟨114, "DU/2012/1529"⟩, ⟨126, "DU/2012/1529"⟩, ⟨128, "DU/1993/211"⟩, ⟨131, "DU/2000/1037"⟩, ⟨133, "DU/2012/1529"⟩, ⟨142, "DU/1964/93"⟩, ⟨143, "DU/1964/93"⟩, ⟨150, "DU/1989/163"⟩, ⟨153, "DU/2003/535"⟩, ⟨157, "DU/1997/741"⟩, ⟨162, "DU/1964/93"⟩, ⟨170, "DU/1960/168"⟩, ⟨171, "DU/1997/741"⟩, ⟨193, "DU/2021/234"⟩, ⟨193, "DU/1997/348"⟩, ⟨218, "DU/2015/1569"⟩, ⟨249, "DU/2019/1924"⟩, ⟨252, "DU/1997/43"⟩, ⟨285, "DU/2016/1920"⟩, ⟨298, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_44

import PlLaw.Ext

/-! DU/2010/963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2017/1566"⟩, ⟨28, "DU/2017/1566"⟩, ⟨29, "DU/2009/100"⟩, ⟨30, "DU/1997/741"⟩, ⟨35, "DU/1960/168"⟩, ⟨36, "DU/1960/168"⟩, ⟨49, "DU/1994/414"⟩, ⟨51, "DU/2005/1399"⟩, ⟨56, "DU/2003/1568"⟩, ⟨61, "DU/1991/351"⟩, ⟨61, "DU/2001/627"⟩, ⟨62, "DU/1997/44"⟩, ⟨63, "DU/2004/880"⟩, ⟨65, "DU/2008/1227"⟩, ⟨66, "DU/2008/1227"⟩, ⟨73, "DU/1994/414"⟩, ⟨74, "DU/2008/1227"⟩, ⟨97, "DU/1997/741"⟩, ⟨99, "DU/2003/717"⟩, ⟨103, "DU/1960/168"⟩, ⟨131, "DU/2008/1227"⟩, ⟨141, "DU/1994/414"⟩, ⟨142, "DU/2015/1777"⟩, ⟨143, "DU/2008/1227"⟩, ⟨144, "DU/2003/717"⟩, ⟨146, "DU/1960/168"⟩, ⟨147, "DU/1960/168"⟩, ⟨150, "DU/2008/1227"⟩, ⟨151, "DU/1994/414"⟩, ⟨153, "DU/2008/1227"⟩, ⟨158, "DU/2014/40"⟩, ⟨172, "DU/1997/741"⟩, ⟨185, "DU/1997/741"⟩, ⟨186, "DU/2014/40"⟩, ⟨201, "DU/1994/414"⟩, ⟨219, "DU/2011/981"⟩, ⟨221, "DU/1989/163"⟩, ⟨235, "DU/2022/655"⟩, ⟨241, "DU/1997/741"⟩, ⟨243, "DU/1991/444"⟩, ⟨250, "DU/1997/741"⟩, ⟨252, "DU/2002/1270"⟩, ⟨257, "DU/2008/1227"⟩, ⟨259, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_963

import PlLaw.Ext

/-! DU/2017/820: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_820
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1989/163"⟩, ⟨19, "DU/2019/2019"⟩, ⟨20, "DU/1997/741"⟩, ⟨22, "DU/1997/741"⟩, ⟨36, "DU/1994/414"⟩, ⟨41, "DU/2008/1227"⟩, ⟨42, "DU/2008/1227"⟩, ⟨43, "DU/1997/741"⟩, ⟨51, "DU/2011/981"⟩, ⟨56, "DU/1991/131"⟩, ⟨57, "DU/1995/78"⟩, ⟨57, "DU/2017/1566"⟩, ⟨60, "DU/2003/1568"⟩, ⟨61, "DU/1985/60"⟩, ⟨62, "DU/2003/789"⟩, ⟨64, "DU/1997/44"⟩, ⟨65, "DU/1989/163"⟩, ⟨71, "DU/1960/168"⟩, ⟨86, "DU/2003/717"⟩, ⟨95, "DU/1960/168"⟩, ⟨96, "DU/1994/414"⟩, ⟨97, "DU/2015/1777"⟩, ⟨121, "DU/1997/741"⟩, ⟨131, "DU/2008/1227"⟩, ⟨132, "DU/2008/1227"⟩, ⟨134, "DU/2003/717"⟩, ⟨144, "DU/2004/880"⟩, ⟨153, "DU/2017/1566"⟩, ⟨155, "DU/2017/1566"⟩, ⟨156, "DU/2017/1566"⟩, ⟨164, "DU/2008/1227"⟩, ⟨166, "DU/1960/168"⟩, ⟨176, "DU/2008/1227"⟩, ⟨177, "DU/1960/168"⟩, ⟨190, "DU/1997/741"⟩, ⟨191, "DU/1997/44"⟩, ⟨210, "DU/1997/741"⟩, ⟨213, "DU/1997/741"⟩, ⟨218, "DU/2017/1566"⟩, ⟨221, "DU/1991/444"⟩, ⟨226, "DU/1997/741"⟩, ⟨229, "DU/2019/2019"⟩, ⟨233, "DU/1960/168"⟩, ⟨235, "DU/1960/168"⟩, ⟨237, "DU/2002/1270"⟩, ⟨241, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_820

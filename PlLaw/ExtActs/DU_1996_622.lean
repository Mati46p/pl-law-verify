import PlLaw.Ext

/-! DU/1996/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/21"⟩, ⟨52, "DU/2013/21"⟩, ⟨71, "DU/2015/1688"⟩, ⟨83, "DU/2013/888"⟩, ⟨190, "DU/2013/21"⟩, ⟨213, "DU/1966/151"⟩, ⟨219, "DU/1989/163"⟩, ⟨231, "DU/2001/627"⟩, ⟨244, "DU/1997/926"⟩, ⟨253, "DU/2019/2019"⟩, ⟨264, "DU/1989/163"⟩, ⟨309, "DU/1994/414"⟩, ⟨314, "DU/1997/884"⟩, ⟨320, "DU/2014/40"⟩, ⟨342, "DU/1994/414"⟩, ⟨347, "DU/2004/593"⟩, ⟨347, "DU/2014/1863"⟩, ⟨387, "DU/2020/2320"⟩, ⟨411, "DU/1997/926"⟩, ⟨413, "DU/1990/95"⟩, ⟨417, "DU/1966/151"⟩, ⟨434, "DU/2013/21"⟩, ⟨466, "DU/2017/1566"⟩, ⟨512, "DU/2018/646"⟩, ⟨514, "DU/2005/565"⟩, ⟨527, "DU/2013/21"⟩, ⟨557, "DU/2013/21"⟩, ⟨561, "DU/2013/21"⟩, ⟨565, "DU/2013/21"⟩, ⟨602, "DU/2013/21"⟩, ⟨615, "DU/2013/888"⟩, ⟨618, "DU/2013/21"⟩, ⟨628, "DU/2013/888"⟩, ⟨631, "DU/2013/21"⟩, ⟨651, "DU/2017/1566"⟩, ⟨652, "DU/2017/1566"⟩, ⟨721, "DU/2012/1529"⟩, ⟨722, "DU/2020/2320"⟩, ⟨742, "DU/2001/627"⟩, ⟨748, "DU/2001/627"⟩, ⟨761, "DU/2001/627"⟩, ⟨762, "DU/2001/627"⟩, ⟨774, "DU/2017/1566"⟩, ⟨775, "DU/1960/168"⟩, ⟨829, "DU/1997/926"⟩, ⟨837, "DU/2001/1148"⟩, ⟨846, "DU/2001/627"⟩, ⟨847, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_622

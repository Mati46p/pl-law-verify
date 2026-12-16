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
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2013/21"⟩, ⟨54, "DU/2013/21"⟩, ⟨73, "DU/2015/1688"⟩, ⟨85, "DU/2013/888"⟩, ⟨210, "DU/1966/151"⟩, ⟨217, "DU/1989/163"⟩, ⟨229, "DU/2001/627"⟩, ⟨242, "DU/1997/926"⟩, ⟨251, "DU/2019/2019"⟩, ⟨262, "DU/1989/163"⟩, ⟨308, "DU/1994/414"⟩, ⟨314, "DU/1997/884"⟩, ⟨320, "DU/2014/40"⟩, ⟨343, "DU/1994/414"⟩, ⟨348, "DU/2004/593"⟩, ⟨348, "DU/2014/1863"⟩, ⟨389, "DU/2020/2320"⟩, ⟨414, "DU/1997/926"⟩, ⟨416, "DU/1990/95"⟩, ⟨420, "DU/1966/151"⟩, ⟨437, "DU/2013/21"⟩, ⟨470, "DU/2017/1566"⟩, ⟨516, "DU/2018/646"⟩, ⟨518, "DU/2005/565"⟩, ⟨531, "DU/2013/21"⟩, ⟨561, "DU/2013/21"⟩, ⟨565, "DU/2013/21"⟩, ⟨569, "DU/2013/21"⟩, ⟨607, "DU/2013/21"⟩, ⟨620, "DU/2013/888"⟩, ⟨623, "DU/2013/21"⟩, ⟨633, "DU/2013/888"⟩, ⟨636, "DU/2013/21"⟩, ⟨657, "DU/2017/1566"⟩, ⟨658, "DU/2017/1566"⟩, ⟨729, "DU/2012/1529"⟩, ⟨730, "DU/2020/2320"⟩, ⟨750, "DU/2001/627"⟩, ⟨756, "DU/2001/627"⟩, ⟨770, "DU/2001/627"⟩, ⟨782, "DU/2017/1566"⟩, ⟨783, "DU/1960/168"⟩, ⟨837, "DU/1997/926"⟩, ⟨850, "DU/2001/1148"⟩, ⟨856, "DU/2001/627"⟩, ⟨857, "DU/2001/627"⟩, ⟨864, "DU/2024/1717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_622

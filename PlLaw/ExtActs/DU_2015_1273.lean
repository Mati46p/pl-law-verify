import PlLaw.Ext

/-! DU/2015/1273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1454" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2013/1414" => .uchylony
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/392" => .uchylony
  | "DU/2014/1589" => .obowiazujacy
  | "DU/2014/486" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1206" => .uchylony
  | "DU/2015/140" => .uchylony
  | "DU/2015/155" => .uchylony
  | "DU/2015/541" => .obowiazujacy
  | "DU/2015/933" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨38, "DU/1997/776"⟩, ⟨39, "DU/2001/1371"⟩, ⟨44, "DU/2014/827"⟩, ⟨44, "DU/2003/1152"⟩, ⟨60, "DU/2015/541"⟩, ⟨60, "DU/2015/1045"⟩, ⟨60, "DU/2011/151"⟩, ⟨73, "DU/2011/1367"⟩, ⟨73, "DU/2011/1454"⟩, ⟨74, "DU/2013/1446"⟩, ⟨74, "DU/2014/486"⟩, ⟨74, "DU/2014/1589"⟩, ⟨92, "DU/2013/21"⟩, ⟨92, "DU/2015/933"⟩, ⟨92, "DU/2005/202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1137"⟩, ⟨38, "DU/2011/721"⟩, ⟨39, "DU/2013/1414"⟩, ⟨44, "DU/2013/392"⟩, ⟨57, "DU/2015/1206"⟩, ⟨57, "DU/2003/1151"⟩, ⟨60, "DU/2015/155"⟩, ⟨92, "DU/2015/140"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1273

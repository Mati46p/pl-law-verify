import PlLaw.Ext

/-! DU/2018/317: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_317
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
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
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2024/1853" => .obowiazujacy
  | "DU/2024/1881" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/602"⟩, ⟨7, "DU/2009/1070"⟩, ⟨10, "DU/2001/43"⟩, ⟨10, "DU/2001/1545"⟩, ⟨13, "DU/1997/602"⟩, ⟨20, "DU/1997/348"⟩, ⟨21, "DU/1997/348"⟩, ⟨23, "DU/1997/602"⟩, ⟨27, "DU/1997/602"⟩, ⟨28, "DU/1997/602"⟩, ⟨29, "DU/1997/602"⟩, ⟨32, "DU/1997/602"⟩, ⟨34, "DU/2011/1367"⟩, ⟨43, "DU/2006/1200"⟩, ⟨44, "DU/2006/1200"⟩, ⟨49, "DU/1997/348"⟩, ⟨51, "DU/1997/348"⟩, ⟨52, "DU/1997/348"⟩, ⟨53, "DU/2019/2019"⟩, ⟨66, "DU/1997/348"⟩, ⟨72, "DU/1985/60"⟩, ⟨86, "DU/1997/348"⟩, ⟨89, "DU/1997/348"⟩, ⟨90, "DU/1997/348"⟩, ⟨91, "DU/1997/348"⟩, ⟨92, "DU/1997/348"⟩, ⟨94, "DU/2021/2269"⟩, ⟨102, "DU/1964/93"⟩, ⟨107, "DU/1997/602"⟩, ⟨111, "DU/1997/348"⟩, ⟨113, "DU/1997/741"⟩, ⟨130, "DU/2003/1568"⟩, ⟨131, "DU/2018/646"⟩, ⟨139, "DU/2003/1568"⟩, ⟨150, "DU/1997/348"⟩, ⟨151, "DU/2003/1568"⟩, ⟨152, "DU/2001/27"⟩, ⟨157, "DU/1994/414"⟩, ⟨214, "DU/1997/348"⟩, ⟨215, "DU/1997/348"⟩, ⟨227, "DU/1997/348"⟩, ⟨229, "DU/2016/1920"⟩, ⟨230, "DU/1997/348"⟩, ⟨360, "DU/2018/646"⟩, ⟨361, "DU/1994/163"⟩, ⟨363, "DU/1960/168"⟩, ⟨364, "DU/1960/168"⟩, ⟨373, "DU/1994/414"⟩, ⟨374, "DU/1994/414"⟩, ⟨384, "DU/1997/602"⟩, ⟨388, "DU/1997/602"⟩, ⟨394, "DU/1997/602"⟩, ⟨398, "DU/2011/13"⟩, ⟨399, "DU/2011/13"⟩, ⟨400, "DU/2011/13"⟩, ⟨407, "DU/1997/602"⟩, ⟨408, "DU/2011/13"⟩, ⟨410, "DU/1997/602"⟩, ⟨427, "DU/2001/627"⟩, ⟨435, "DU/1997/602"⟩, ⟨442, "DU/1997/602"⟩, ⟨443, "DU/1997/602"⟩, ⟨462, "DU/2004/880"⟩, ⟨463, "DU/1997/602"⟩, ⟨471, "DU/1994/414"⟩, ⟨480, "DU/1997/602"⟩, ⟨549, "DU/1995/439"⟩, ⟨640, "DU/1997/348"⟩, ⟨649, "DU/1997/741"⟩, ⟨651, "DU/1997/602"⟩, ⟨667, "DU/2019/2019"⟩, ⟨669, "DU/2019/2019"⟩, ⟨671, "DU/2019/2019"⟩, ⟨712, "DU/1997/348"⟩, ⟨760, "DU/2024/1881"⟩, ⟨760, "DU/2024/1853"⟩, ⟨760, "DU/2021/464"⟩, ⟨781, "DU/1997/602"⟩, ⟨782, "DU/2011/13"⟩, ⟨783, "DU/1985/60"⟩, ⟨784, "DU/1997/348"⟩, ⟨785, "DU/1991/350"⟩, ⟨786, "DU/1992/86"⟩, ⟨787, "DU/2009/11"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨386, "DU/2001/1403"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_317

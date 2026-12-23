import PlLaw.Ext

/-! DU/2018/9: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_9
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1997/348"⟩, ⟨20, "DU/1997/348"⟩, ⟨30, "DU/1997/348"⟩, ⟨32, "DU/1997/348"⟩, ⟨33, "DU/1997/348"⟩, ⟨39, "DU/1997/348"⟩, ⟨41, "DU/1997/348"⟩, ⟨42, "DU/1997/348"⟩, ⟨43, "DU/1997/348"⟩, ⟨46, "DU/1997/348"⟩, ⟨47, "DU/1997/348"⟩, ⟨48, "DU/1997/348"⟩, ⟨49, "DU/1997/348"⟩, ⟨76, "DU/2025/159"⟩, ⟨195, "DU/2015/478"⟩, ⟨196, "DU/2015/478"⟩, ⟨197, "DU/2015/478"⟩, ⟨201, "DU/1997/348"⟩, ⟨202, "DU/2021/234"⟩, ⟨206, "DU/1997/348"⟩, ⟨223, "DU/1997/348"⟩, ⟨247, "DU/2008/1227"⟩, ⟨416, "DU/1997/348"⟩, ⟨565, "DU/2004/1291"⟩, ⟨605, "DU/2007/331"⟩, ⟨606, "DU/2007/331"⟩, ⟨627, "DU/2004/1291"⟩, ⟨641, "DU/2019/2019"⟩, ⟨728, "DU/1997/348"⟩, ⟨746, "DU/1997/348"⟩, ⟨760, "DU/1997/348"⟩, ⟨784, "DU/2007/905"⟩, ⟨794, "DU/2015/478"⟩, ⟨795, "DU/2019/42"⟩, ⟨813, "DU/2004/535"⟩, ⟨844, "DU/1997/553"⟩, ⟨895, "DU/1997/348"⟩, ⟨902, "DU/1997/348"⟩, ⟨927, "DU/1997/348"⟩, ⟨933, "DU/2018/9"⟩, ⟨934, "DU/2016/1579"⟩, ⟨938, "DU/1997/348"⟩, ⟨951, "DU/2004/535"⟩, ⟨966, "DU/1992/86"⟩, ⟨986, "DU/2007/905"⟩, ⟨989, "DU/1964/93"⟩, ⟨989, "DU/2000/959"⟩, ⟨994, "DU/1992/86"⟩, ⟨1002, "DU/2004/1291"⟩, ⟨1003, "DU/2004/1291"⟩, ⟨1022, "DU/1964/296"⟩, ⟨1094, "DU/2025/159"⟩, ⟨1097, "DU/2025/159"⟩, ⟨1120, "DU/1997/348"⟩, ⟨1133, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨713, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_9

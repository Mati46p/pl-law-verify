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
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2025/290" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1997/348"⟩, ⟨18, "DU/1997/348"⟩, ⟨28, "DU/1997/348"⟩, ⟨30, "DU/1997/348"⟩, ⟨31, "DU/1997/348"⟩, ⟨37, "DU/1997/348"⟩, ⟨38, "DU/1997/348"⟩, ⟨39, "DU/1997/348"⟩, ⟨40, "DU/1997/348"⟩, ⟨43, "DU/1997/348"⟩, ⟨44, "DU/1997/348"⟩, ⟨45, "DU/1997/348"⟩, ⟨46, "DU/1997/348"⟩, ⟨68, "DU/2025/159"⟩, ⟨166, "DU/2015/478"⟩, ⟨167, "DU/2015/478"⟩, ⟨168, "DU/2015/478"⟩, ⟨172, "DU/1997/348"⟩, ⟨173, "DU/2021/234"⟩, ⟨176, "DU/1997/348"⟩, ⟨192, "DU/1997/348"⟩, ⟨212, "DU/2008/1227"⟩, ⟨365, "DU/1997/348"⟩, ⟨514, "DU/2004/1291"⟩, ⟨552, "DU/2007/331"⟩, ⟨553, "DU/2007/331"⟩, ⟨574, "DU/2004/1291"⟩, ⟨587, "DU/2019/2019"⟩, ⟨670, "DU/1997/348"⟩, ⟨688, "DU/1997/348"⟩, ⟨701, "DU/1997/348"⟩, ⟨724, "DU/2007/905"⟩, ⟨734, "DU/2015/478"⟩, ⟨735, "DU/2019/42"⟩, ⟨754, "DU/2004/535"⟩, ⟨784, "DU/1997/553"⟩, ⟨834, "DU/1997/348"⟩, ⟨840, "DU/1997/348"⟩, ⟨865, "DU/1997/348"⟩, ⟨871, "DU/2018/9"⟩, ⟨872, "DU/2016/1579"⟩, ⟨876, "DU/1997/348"⟩, ⟨885, "DU/2004/535"⟩, ⟨900, "DU/1992/86"⟩, ⟨922, "DU/2007/905"⟩, ⟨925, "DU/1964/93"⟩, ⟨925, "DU/2000/959"⟩, ⟨930, "DU/1992/86"⟩, ⟨938, "DU/2004/1291"⟩, ⟨959, "DU/1964/296"⟩, ⟨1026, "DU/2025/159"⟩, ⟨1027, "DU/2025/159"⟩, ⟨1045, "DU/1997/348"⟩, ⟨1058, "DU/1997/348"⟩, ⟨1162, "DU/2025/290"⟩, ⟨1163, "DU/2025/159"⟩, ⟨1223, "DU/2018/1000"⟩, ⟨1223, "DU/2019/125"⟩, ⟨1225, "DU/2021/1093"⟩, ⟨1243, "DU/1997/348"⟩, ⟨1244, "DU/2015/478"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨656, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_9

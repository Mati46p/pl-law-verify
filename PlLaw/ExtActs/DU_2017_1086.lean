import PlLaw.Ext

/-! DU/2017/1086: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1086
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1983" => .uchylony
  | "DU/2018/2067" => .uchylony
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/574" => .uchylony
  | "DU/2018/770" => .obowiazujacy
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1169" => .uchylony
  | "DU/2019/1265" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/553" => .uchylony
  | "DU/2019/688" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2017/1086"⟩, ⟨0, "DU/2018/770"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2017/1086"⟩, ⟨3, "DU/2018/770"⟩, ⟨7, "DU/2018/2245"⟩, ⟨7, "DU/2019/730"⟩, ⟨7, "DU/2003/1568"⟩, ⟨16, "DU/2003/1568"⟩, ⟨17, "DU/2003/1568"⟩, ⟨18, "DU/2019/730"⟩, ⟨18, "DU/1983/173"⟩, ⟨19, "DU/2019/115"⟩, ⟨19, "DU/2019/730"⟩, ⟨19, "DU/1991/493"⟩, ⟨20, "DU/2018/1669"⟩, ⟨20, "DU/1997/539"⟩, ⟨25, "DU/2003/873"⟩, ⟨33, "DU/2019/1309"⟩, ⟨33, "DU/2016/2261"⟩, ⟨59, "DU/2016/2261"⟩, ⟨72, "DU/1991/493"⟩, ⟨80, "DU/2004/622"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩, ⟨140, "DU/1964/296"⟩, ⟨161, "DU/2003/1568"⟩, ⟨170, "DU/1964/296"⟩, ⟨186, "DU/1964/296"⟩, ⟨187, "DU/1964/93"⟩, ⟨187, "DU/1964/296"⟩, ⟨188, "DU/2019/1043"⟩, ⟨188, "DU/2018/770"⟩, ⟨188, "DU/2018/2244"⟩, ⟨188, "DU/1964/296"⟩, ⟨192, "DU/2003/1568"⟩, ⟨198, "DU/1991/493"⟩, ⟨205, "DU/2003/1568"⟩, ⟨219, "DU/2003/1568"⟩, ⟨230, "DU/2003/1568"⟩, ⟨248, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2018/2067"⟩, ⟨18, "DU/2019/553"⟩, ⟨19, "DU/2018/1983"⟩, ⟨20, "DU/2018/574"⟩, ⟨25, "DU/2019/688"⟩, ⟨33, "DU/2019/1265"⟩, ⟨80, "DU/2019/1169"⟩, ⟨105, "DU/2019/869"⟩, ⟨140, "DU/2018/1360"⟩, ⟨187, "DU/2019/1145"⟩, ⟨188, "DU/2019/785"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1086

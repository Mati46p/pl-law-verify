import PlLaw.Ext

/-! DU/2020/1517: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1517
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/1238" => .obowiazujacy
  | "DU/2019/1610" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/821" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/110" => .uchylony
  | "DU/2020/1268" => .uchylony
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/332" => .uchylony
  | "DU/2020/346" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/725" => .uchylony
  | "DU/2020/808" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/284"⟩, ⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/695"⟩, ⟨0, "DU/2020/1087"⟩, ⟨0, "DU/1997/602"⟩, ⟨106, "DU/2019/1238"⟩, ⟨106, "DU/2020/568"⟩, ⟨106, "DU/2020/956"⟩, ⟨106, "DU/2020/1086"⟩, ⟨106, "DU/1971/114"⟩, ⟨107, "DU/1997/553"⟩, ⟨108, "DU/2019/1610"⟩, ⟨108, "DU/2020/284"⟩, ⟨108, "DU/2005/202"⟩, ⟨127, "DU/2020/568"⟩, ⟨127, "DU/2020/695"⟩, ⟨127, "DU/2005/565"⟩, ⟨130, "DU/2020/875"⟩, ⟨130, "DU/2007/1378"⟩, ⟨131, "DU/2020/695"⟩, ⟨131, "DU/2020/875"⟩, ⟨131, "DU/2010/1131"⟩, ⟨132, "DU/2011/151"⟩, ⟨145, "DU/2018/957"⟩, ⟨145, "DU/2019/730"⟩, ⟨146, "DU/2019/53"⟩, ⟨147, "DU/2019/2019"⟩, ⟨147, "DU/2020/288"⟩, ⟨147, "DU/2020/1492"⟩, ⟨179, "DU/2018/957"⟩, ⟨179, "DU/2019/730"⟩, ⟨179, "DU/2020/1517"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/110"⟩, ⟨106, "DU/2019/821"⟩, ⟨107, "DU/2020/1444"⟩, ⟨127, "DU/2020/346"⟩, ⟨130, "DU/2020/808"⟩, ⟨131, "DU/2020/332"⟩, ⟨132, "DU/2020/1268"⟩, ⟨146, "DU/2020/725"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1517

import PlLaw.Ext

/-! DU/2020/1339: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1339
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/155" => .uchylony
  | "DU/2019/544" => .uchylony
  | "DU/2019/667" => .uchylony
  | "DU/2020/1064" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2019/1495"⟩, ⟨19, "DU/2020/424"⟩, ⟨19, "DU/2020/1086"⟩, ⟨19, "DU/2018/646"⟩, ⟨36, "DU/2020/1086"⟩, ⟨36, "DU/2016/542"⟩, ⟨44, "DU/1997/553"⟩, ⟨81, "DU/1997/553"⟩, ⟨89, "DU/1997/553"⟩, ⟨101, "DU/1997/553"⟩, ⟨120, "DU/1997/553"⟩, ⟨135, "DU/1997/553"⟩, ⟨152, "DU/1997/553"⟩, ⟨162, "DU/1997/553"⟩, ⟨173, "DU/2016/542"⟩, ⟨176, "DU/2016/542"⟩, ⟨189, "DU/2016/542"⟩, ⟨190, "DU/2016/542"⟩, ⟨192, "DU/2016/542"⟩, ⟨195, "DU/2016/542"⟩, ⟨202, "DU/1997/553"⟩, ⟨203, "DU/2016/542"⟩, ⟨228, "DU/2018/646"⟩, ⟨238, "DU/1991/335"⟩, ⟨239, "DU/2020/568"⟩, ⟨239, "DU/2020/1086"⟩, ⟨239, "DU/2000/1321"⟩, ⟨240, "DU/2002/1360"⟩, ⟨243, "DU/2011/981"⟩, ⟨262, "DU/2020/1339"⟩, ⟨262, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2019/1292"⟩, ⟨36, "DU/2019/544"⟩, ⟨238, "DU/2020/995"⟩, ⟨239, "DU/2019/667"⟩, ⟨240, "DU/2019/155"⟩, ⟨243, "DU/2020/1064"⟩, ⟨262, "DU/2019/155"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1339

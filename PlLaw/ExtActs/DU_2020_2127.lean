import PlLaw.Ext

/-! DU/2020/2127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1654" => .obowiazujacy
  | "DU/2019/51" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1100" => .uchylony
  | "DU/2020/1219" => .uchylony
  | "DU/2020/122" => .uchylony
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1465" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/22" => .uchylony
  | "DU/2020/264" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/284"⟩, ⟨0, "DU/2020/412"⟩, ⟨0, "DU/2008/1459"⟩, ⟨53, "DU/2020/1339"⟩, ⟨53, "DU/1991/335"⟩, ⟨56, "DU/1991/350"⟩, ⟨57, "DU/1994/414"⟩, ⟨58, "DU/2020/568"⟩, ⟨58, "DU/2020/1086"⟩, ⟨58, "DU/2020/1747"⟩, ⟨58, "DU/1997/484"⟩, ⟨59, "DU/2001/27"⟩, ⟨60, "DU/2020/1378"⟩, ⟨60, "DU/2020/1565"⟩, ⟨60, "DU/2001/627"⟩, ⟨67, "DU/2020/284"⟩, ⟨67, "DU/2016/831"⟩, ⟨75, "DU/2017/1529"⟩, ⟨76, "DU/2018/1654"⟩, ⟨77, "DU/2019/51"⟩, ⟨102, "DU/2020/1378"⟩, ⟨102, "DU/2020/1565"⟩, ⟨102, "DU/2020/2127"⟩, ⟨102, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/22"⟩, ⟨53, "DU/2020/995"⟩, ⟨56, "DU/2020/1426"⟩, ⟨57, "DU/2020/1333"⟩, ⟨58, "DU/2020/122"⟩, ⟨59, "DU/2020/1465"⟩, ⟨60, "DU/2020/1219"⟩, ⟨67, "DU/2020/264"⟩, ⟨75, "DU/2020/1100"⟩, ⟨102, "DU/2020/1219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2127

import PlLaw.Ext

/-! DU/2018/3: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_3
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/1254" => .uchylony
  | "DU/2016/2062" => .uchylony
  | "DU/2016/2103" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/976" => .uchylony
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2017/1183" => .obowiazujacy
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/2188" => .uchylony
  | "DU/2017/2243" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2261"⟩, ⟨0, "DU/2017/1139"⟩, ⟨0, "DU/2017/1183"⟩, ⟨0, "DU/2017/1452"⟩, ⟨0, "DU/2011/714"⟩, ⟨19, "DU/2017/2265"⟩, ⟨19, "DU/1997/753"⟩, ⟨20, "DU/2001/1070"⟩, ⟨21, "DU/2002/1269"⟩, ⟨22, "DU/2016/2103"⟩, ⟨22, "DU/2016/2261"⟩, ⟨22, "DU/2017/38"⟩, ⟨22, "DU/2017/1452"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/976"⟩, ⟨19, "DU/2017/2243"⟩, ⟨20, "DU/2016/2062"⟩, ⟨21, "DU/2017/2188"⟩, ⟨22, "DU/2016/1254"⟩, ⟨22, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_3

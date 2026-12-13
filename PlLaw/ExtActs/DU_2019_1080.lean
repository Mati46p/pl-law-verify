import PlLaw.Ext

/-! DU/2019/1080: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1080
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/1025" => .uchylony
  | "DU/2018/1104" => .obowiazujacy
  | "DU/2018/1154" => .uchylony
  | "DU/2018/1285" => .uchylony
  | "DU/2018/1405" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/817" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1637"⟩, ⟨0, "DU/2003/592"⟩, ⟨58, "DU/2019/730"⟩, ⟨58, "DU/1982/210"⟩, ⟨61, "DU/1991/464"⟩, ⟨64, "DU/2017/623"⟩, ⟨95, "DU/2017/623"⟩, ⟨114, "DU/2018/1104"⟩, ⟨114, "DU/2018/1629"⟩, ⟨114, "DU/2018/2073"⟩, ⟨114, "DU/2018/2244"⟩, ⟨114, "DU/2019/80"⟩, ⟨114, "DU/1964/93"⟩, ⟨115, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1405"⟩, ⟨0, "DU/2018/1496"⟩, ⟨58, "DU/2018/1285"⟩, ⟨61, "DU/2019/817"⟩, ⟨95, "DU/2018/1154"⟩, ⟨114, "DU/2018/1025"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1080

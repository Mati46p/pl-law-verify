import PlLaw.Ext

/-! DU/2020/190: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_190
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1465" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/2167" => .uchylony
  | "DU/2019/2216" => .uchylony
  | "DU/2019/52" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/609" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/740" => .uchylony
  | "DU/2019/825" => .uchylony
  | "DU/2019/84" => .uchylony
  | "DU/2019/914" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/55"⟩, ⟨0, "DU/2019/60"⟩, ⟨0, "DU/2019/125"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2001/1070"⟩, ⟨59, "DU/2018/5"⟩, ⟨77, "DU/1997/753"⟩, ⟨90, "DU/2002/1269"⟩, ⟨104, "DU/2019/609"⟩, ⟨104, "DU/2019/730"⟩, ⟨104, "DU/2019/914"⟩, ⟨104, "DU/2011/714"⟩, ⟨109, "DU/2016/177"⟩, ⟨140, "DU/2019/914"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/52"⟩, ⟨0, "DU/2019/1465"⟩, ⟨59, "DU/2019/825"⟩, ⟨77, "DU/2019/2216"⟩, ⟨90, "DU/2019/2167"⟩, ⟨104, "DU/2019/84"⟩, ⟨109, "DU/2019/740"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_190

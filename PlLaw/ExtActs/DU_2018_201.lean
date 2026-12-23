import PlLaw.Ext

/-! DU/2018/201: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_201
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2016/1713" => .uchylony
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/1904" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2226" => .uchylony
  | "DU/2017/2400" => .obowiazujacy
  | "DU/2017/2405" => .obowiazujacy
  | "DU/2017/665" => .uchylony
  | "DU/2017/666" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2405"⟩, ⟨0, "DU/2018/5"⟩, ⟨0, "DU/2018/106"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/1997/555"⟩, ⟨10, "DU/2017/666"⟩, ⟨10, "DU/2017/768"⟩, ⟨10, "DU/2017/1452"⟩, ⟨10, "DU/2017/2217"⟩, ⟨10, "DU/2017/2400"⟩, ⟨10, "DU/1997/557"⟩, ⟨11, "DU/1999/930"⟩, ⟨18, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1904"⟩, ⟨10, "DU/2017/665"⟩, ⟨11, "DU/2017/2226"⟩, ⟨18, "DU/2016/1713"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_201

import PlLaw.Ext

/-! DU/2019/1030: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1030
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/25" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2016/1790" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/1930" => .uchylony
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2019/545" => .uchylony
  | "DU/2019/643" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/1203"⟩, ⟨19, "DU/2018/2227"⟩, ⟨19, "DU/2001/25"⟩, ⟨20, "DU/2018/2245"⟩, ⟨20, "DU/2018/2354"⟩, ⟨20, "DU/2019/643"⟩, ⟨20, "DU/2019/730"⟩, ⟨21, "DU/2016/831"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1790"⟩, ⟨19, "DU/2018/1930"⟩, ⟨20, "DU/2018/1954"⟩, ⟨20, "DU/2004/1800"⟩, ⟨21, "DU/2019/545"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1030

import PlLaw.Ext

/-! DU/2018/79: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_79
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2015/1094" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2060" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/2200" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1926"⟩, ⟨0, "DU/1997/602"⟩, ⟨43, "DU/1971/114"⟩, ⟨44, "DU/2018/12"⟩, ⟨44, "DU/2001/1371"⟩, ⟨47, "DU/2016/1948"⟩, ⟨47, "DU/2017/1089"⟩, ⟨47, "DU/2017/1926"⟩, ⟨47, "DU/2017/2361"⟩, ⟨47, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1260"⟩, ⟨43, "DU/2015/1094"⟩, ⟨44, "DU/2017/2200"⟩, ⟨47, "DU/2016/2060"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_79

import PlLaw.Ext

/-! DU/2017/1926: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1926
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2001" => .obowiazujacy
  | "DU/2016/2060" => .uchylony
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1170" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1537" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨17, "DU/2016/1948"⟩, ⟨17, "DU/2017/1089"⟩, ⟨17, "DU/2003/1152"⟩, ⟨18, "DU/2015/1273"⟩, ⟨41, "DU/2017/1089"⟩, ⟨41, "DU/2015/1844"⟩, ⟨42, "DU/2016/1948"⟩, ⟨42, "DU/2016/2255"⟩, ⟨42, "DU/2017/379"⟩, ⟨42, "DU/2017/1537"⟩, ⟨43, "DU/2016/2001"⟩, ⟨45, "DU/2016/1948"⟩, ⟨45, "DU/2017/1089"⟩, ⟨45, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1260"⟩, ⟨17, "DU/2016/2060"⟩, ⟨41, "DU/2017/1170"⟩, ⟨45, "DU/2016/2060"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1926

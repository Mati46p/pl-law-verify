import PlLaw.Ext

/-! DU/2018/4: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_4
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1999/688" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/15" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2138"⟩, ⟨0, "DU/2016/2255"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/962"⟩, ⟨0, "DU/1974/141"⟩, ⟨1, "DU/1999/688"⟩, ⟨1, "DU/2014/498"⟩, ⟨2, "DU/2017/1089"⟩, ⟨2, "DU/2011/112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1666"⟩, ⟨2, "DU/2017/15"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_4

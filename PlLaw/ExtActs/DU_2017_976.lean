import PlLaw.Ext

/-! DU/2017/976: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_976
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/525" => .uchylony
  | "DU/2016/1345" => .uchylony
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/884" => .uchylony
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2001/636"⟩, ⟨49, "DU/2015/1960"⟩, ⟨49, "DU/2016/1948"⟩, ⟨49, "DU/2016/2260"⟩, ⟨49, "DU/2017/935"⟩, ⟨49, "DU/2009/206"⟩, ⟨62, "DU/2016/2138"⟩, ⟨62, "DU/2016/2255"⟩, ⟨62, "DU/2017/60"⟩, ⟨62, "DU/2017/962"⟩, ⟨62, "DU/1974/141"⟩, ⟨64, "DU/2016/1605"⟩, ⟨64, "DU/2016/1807"⟩, ⟨64, "DU/2016/1948"⟩, ⟨64, "DU/2016/2260"⟩, ⟨64, "DU/2017/379"⟩, ⟨64, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/884"⟩, ⟨49, "DU/2015/525"⟩, ⟨62, "DU/2016/1666"⟩, ⟨64, "DU/2016/1345"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_976

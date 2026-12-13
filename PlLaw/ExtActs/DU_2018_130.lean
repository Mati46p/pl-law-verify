import PlLaw.Ext

/-! DU/2018/130: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_130
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2014/1195" => .obowiazujacy
  | "DU/2015/1438" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1123" => .uchylony
  | "DU/2017/15" => .uchylony
  | "DU/2017/1868" => .uchylony
  | "DU/2017/1875" => .uchylony
  | "DU/2017/2096" => .uchylony
  | "DU/2018/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2232"⟩, ⟨0, "DU/1990/95"⟩, ⟨20, "DU/1998/578"⟩, ⟨39, "DU/1998/576"⟩, ⟨59, "DU/2002/361"⟩, ⟨60, "DU/2017/1089"⟩, ⟨60, "DU/2018/4"⟩, ⟨60, "DU/2011/112"⟩, ⟨356, "DU/2014/1195"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1875"⟩, ⟨20, "DU/2017/1868"⟩, ⟨39, "DU/2017/2096"⟩, ⟨59, "DU/2015/1438"⟩, ⟨60, "DU/2017/15"⟩, ⟨356, "DU/2017/1123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_130

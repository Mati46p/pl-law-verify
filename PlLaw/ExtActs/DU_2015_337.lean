import PlLaw.Ext

/-! DU/2015/337: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_337
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/493" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/337" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/296" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2017/862" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2017/1139"⟩, ⟨0, "DU/2015/337"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2016/1202"⟩, ⟨2, "DU/2016/2260"⟩, ⟨3, "DU/2017/1089"⟩, ⟨5, "DU/2015/337"⟩, ⟨6, "DU/2016/1202"⟩, ⟨7, "DU/2016/2260"⟩, ⟨8, "DU/2017/1089"⟩, ⟨17, "DU/1991/493"⟩, ⟨67, "DU/1991/493"⟩, ⟨68, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨17, "DU/2017/862"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_337

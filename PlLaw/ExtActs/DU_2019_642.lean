import PlLaw.Ext

/-! DU/2019/642: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_642
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/43" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/2128" => .uchylony
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2340" => .obowiazujacy
  | "DU/2018/262" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/586" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1137"⟩, ⟨0, "DU/2018/1694"⟩, ⟨0, "DU/2019/125"⟩, ⟨0, "DU/2001/43"⟩, ⟨72, "DU/2018/1629"⟩, ⟨72, "DU/2018/1669"⟩, ⟨72, "DU/2018/2340"⟩, ⟨72, "DU/2011/168"⟩, ⟨73, "DU/2015/222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2128"⟩, ⟨72, "DU/2018/262"⟩, ⟨73, "DU/2019/586"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_642

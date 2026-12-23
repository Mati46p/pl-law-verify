import PlLaw.Ext

/-! DU/2019/992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/450" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2018/2032" => .uchylony
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2018/690" => .uchylony
  | "DU/2019/131" => .obowiazujacy
  | "DU/2019/25" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/752" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2529"⟩, ⟨0, "DU/2019/131"⟩, ⟨0, "DU/1998/1016"⟩, ⟨12, "DU/2019/730"⟩, ⟨12, "DU/1992/450"⟩, ⟨15, "DU/2019/730"⟩, ⟨15, "DU/2019/752"⟩, ⟨15, "DU/2015/693"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2032"⟩, ⟨12, "DU/2019/25"⟩, ⟨15, "DU/2018/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_992

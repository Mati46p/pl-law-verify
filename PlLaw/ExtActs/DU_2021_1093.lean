import PlLaw.Ext

/-! DU/2021/1093: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1093
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1088" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2025/759" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨9, "DU/2001/636"⟩, ⟨9, "DU/2009/11"⟩, ⟨9, "DU/2018/9"⟩, ⟨9, "DU/2018/2538"⟩, ⟨9, "DU/2021/234"⟩, ⟨178, "DU/2016/65"⟩, ⟨206, "DU/2016/1165"⟩, ⟨207, "DU/2001/636"⟩, ⟨208, "DU/2006/1200"⟩, ⟨209, "DU/2007/343"⟩, ⟨214, "DU/2009/11"⟩, ⟨215, "DU/1997/348"⟩, ⟨219, "DU/2014/1088"⟩, ⟨220, "DU/2015/478"⟩, ⟨253, "DU/2018/9"⟩, ⟨285, "DU/2019/42"⟩, ⟨312, "DU/2018/2538"⟩, ⟨313, "DU/2019/1524"⟩, ⟨316, "DU/2021/234"⟩, ⟨366, "DU/2025/759"⟩, ⟨434, "DU/2019/1524"⟩, ⟨437, "DU/2019/1524"⟩, ⟨442, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1093

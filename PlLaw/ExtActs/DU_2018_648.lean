import PlLaw.Ext

/-! DU/2018/648: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_648
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨10, "DU/2006/1592"⟩, ⟨13, "DU/2015/1240"⟩, ⟨46, "DU/2018/646"⟩, ⟨48, "DU/2018/646"⟩, ⟨49, "DU/2018/5"⟩, ⟨50, "DU/2018/5"⟩, ⟨51, "DU/1964/296"⟩, ⟨56, "DU/2018/5"⟩, ⟨79, "DU/2010/1228"⟩, ⟨110, "DU/2018/650"⟩, ⟨112, "DU/2025/769"⟩, ⟨116, "DU/2018/1000"⟩, ⟨116, "DU/2019/125"⟩, ⟨117, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_648

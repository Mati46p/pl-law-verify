import PlLaw.Ext

/-! DU/2018/1633: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1633
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/44" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2009/975" => .uchylony
  | "DU/2017/1054" => .uchylony
  | "DU/2017/1168" => .uchylony
  | "DU/2017/2212" => .uchylony
  | "DU/2018/1131" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1616" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/664"⟩, ⟨0, "DU/2001/44"⟩, ⟨8, "DU/2003/2221"⟩, ⟨21, "DU/2018/1616"⟩, ⟨22, "DU/2018/646"⟩, ⟨22, "DU/2018/1479"⟩, ⟨22, "DU/2018/1629"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2212"⟩, ⟨8, "DU/2018/1131"⟩, ⟨20, "DU/2017/1168"⟩, ⟨20, "DU/2005/68"⟩, ⟨21, "DU/2017/1054"⟩, ⟨21, "DU/2009/975"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1633

import PlLaw.Ext

/-! DU/2018/2348: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2348
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1654" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2204" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/427" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/755" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨29, "DU/1997/741"⟩, ⟨30, "DU/2018/650"⟩, ⟨30, "DU/2018/1654"⟩, ⟨30, "DU/2018/1669"⟩, ⟨30, "DU/2006/1200"⟩, ⟨31, "DU/2018/317"⟩, ⟨31, "DU/2018/1356"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/755"⟩, ⟨29, "DU/2018/2204"⟩, ⟨30, "DU/2018/427"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2348

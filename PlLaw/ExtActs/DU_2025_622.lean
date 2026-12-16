import PlLaw.Ext

/-! DU/2025/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨16, "DU/1997/926"⟩, ⟨17, "DU/1998/887"⟩, ⟨20, "DU/1999/999"⟩, ⟨23, "DU/2012/161"⟩, ⟨24, "DU/2013/1650"⟩, ⟨25, "DU/1990/462"⟩, ⟨71, "DU/2017/59"⟩, ⟨72, "DU/2017/1530"⟩, ⟨73, "DU/2018/646"⟩, ⟨76, "DU/2018/1668"⟩, ⟨137, "DU/2025/621"⟩, ⟨144, "DU/2018/649"⟩, ⟨192, "DU/1991/425"⟩, ⟨192, "DU/2012/161"⟩, ⟨192, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨137, "DU/2004/1001"⟩, ⟨138, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_622

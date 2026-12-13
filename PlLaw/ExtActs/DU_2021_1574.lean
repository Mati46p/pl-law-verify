import PlLaw.Ext

/-! DU/2021/1574: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1574
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2017/8" => .obowiazujacy
  | "DU/2017/973" => .obowiazujacy
  | "DU/2019/1024" => .uchylony
  | "DU/2019/987" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/402" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2303"⟩, ⟨11, "DU/2021/1163"⟩, ⟨11, "DU/2021/1243"⟩, ⟨11, "DU/2021/1551"⟩, ⟨11, "DU/1991/350"⟩, ⟨14, "DU/2017/8"⟩, ⟨15, "DU/2017/973"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/402"⟩, ⟨11, "DU/2021/1128"⟩, ⟨14, "DU/2019/987"⟩, ⟨15, "DU/2019/1024"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1574

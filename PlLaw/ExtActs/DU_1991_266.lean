import PlLaw.Ext

/-! DU/1991/266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1991/266" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1509" => .uchylony
  | "DU/2022/1691" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1195"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1991/266"⟩, ⟨1, "DU/2023/1195"⟩, ⟨17, "DU/1980/18"⟩, ⟨16, "DU/2023/1088"⟩, ⟨16, "DU/2023/1234"⟩, ⟨16, "DU/2018/1668"⟩, ⟨25, "DU/2023/1195"⟩, ⟨25, "DU/2008/1505"⟩, ⟨27, "DU/2008/1505"⟩, ⟨120, "DU/1966/151"⟩, ⟨134, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2019/1509"⟩, ⟨16, "DU/2023/742"⟩, ⟨25, "DU/2022/1691"⟩, ⟨120, "DU/2022/479"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_266

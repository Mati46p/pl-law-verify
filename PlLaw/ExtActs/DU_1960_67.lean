import PlLaw.Ext

/-! DU/1960/67: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1960_67
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1927/833" => .uchylony
  | "DU/1931/340" => .uchylony
  | "DU/1932/392" => .uchylony
  | "DU/1949/339" => .uchylony
  | "DU/1949/367" => .uchylony
  | "DU/1960/67" => .obowiazujacy
  | "DU/1962/169" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1989/55" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/32" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/1960/67"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/1982/80"⟩, ⟨3, "DU/1989/55"⟩, ⟨4, "DU/1998/668"⟩, ⟨5, "DU/2022/32"⟩, ⟨8, "DU/1982/80"⟩, ⟨9, "DU/1989/55"⟩, ⟨10, "DU/1998/668"⟩, ⟨11, "DU/2022/32"⟩, ⟨36, "DU/1923/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1962/169"⟩, ⟨7, "DU/1962/169"⟩, ⟨24, "DU/1949/339"⟩, ⟨36, "DU/1927/833"⟩, ⟨37, "DU/1949/367"⟩, ⟨38, "DU/1932/392"⟩, ⟨39, "DU/1931/340"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1960_67

import PlLaw.Ext

/-! DU/1994/363: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_363
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/99" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/39" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1130" => .uchylony
  | "DU/2024/530" => .uchylony
  | "DU/2024/589" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/1994/363"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1998/668"⟩, ⟨2, "DU/2000/700"⟩, ⟨4, "DU/2002/1683"⟩, ⟨6, "DU/2004/2703"⟩, ⟨7, "DU/2023/1688"⟩, ⟨9, "DU/1998/668"⟩, ⟨10, "DU/2000/700"⟩, ⟨12, "DU/2002/1683"⟩, ⟨14, "DU/2004/2703"⟩, ⟨15, "DU/2023/1688"⟩, ⟨19, "DU/2024/1089"⟩, ⟨19, "DU/1991/444"⟩, ⟨19, "DU/1991/464"⟩, ⟨27, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2002/984"⟩, ⟨5, "DU/2004/39"⟩, ⟨11, "DU/2002/984"⟩, ⟨13, "DU/2004/39"⟩, ⟨19, "DU/2024/530"⟩, ⟨19, "DU/2024/589"⟩, ⟨20, "DU/1991/127"⟩, ⟨20, "DU/1985/99"⟩, ⟨27, "DU/2024/1130"⟩, ⟨54, "DU/1991/446"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_363

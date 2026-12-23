import PlLaw.Ext

/-! DU/2021/2459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1740" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2345" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1104" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2053" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2232" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/1509"⟩, ⟨0, "DU/1964/93"⟩, ⟨10, "DU/1964/296"⟩, ⟨13, "DU/2006/1410"⟩, ⟨23, "DU/2020/374"⟩, ⟨27, "DU/2020/1291"⟩, ⟨27, "DU/2020/1493"⟩, ⟨27, "DU/2020/2112"⟩, ⟨27, "DU/2020/2345"⟩, ⟨27, "DU/2020/2401"⟩, ⟨27, "DU/2021/2232"⟩, ⟨34, "DU/2020/2401"⟩, ⟨34, "DU/2021/1104"⟩, ⟨35, "DU/2021/2232"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1740"⟩, ⟨10, "DU/2021/1805"⟩, ⟨13, "DU/2021/2053"⟩, ⟨23, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2459

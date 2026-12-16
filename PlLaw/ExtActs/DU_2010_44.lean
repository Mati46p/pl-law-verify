import PlLaw.Ext

/-! DU/2010/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1212" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1109" => .uchylony
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/559" => .uchylony
  | "DU/2024/594" => .uchylony
  | "DU/2024/959" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1237"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2010/44"⟩, ⟨1, "DU/2024/1237"⟩, ⟨27, "DU/2024/1237"⟩, ⟨27, "DU/2007/331"⟩, ⟨30, "DU/2015/1348"⟩, ⟨31, "DU/2015/1513"⟩, ⟨56, "DU/1964/296"⟩, ⟨65, "DU/2007/331"⟩, ⟨66, "DU/2007/331"⟩, ⟨73, "DU/2007/331"⟩, ⟨93, "DU/1964/296"⟩, ⟨101, "DU/2007/331"⟩, ⟨109, "DU/2007/331"⟩, ⟨117, "DU/2007/331"⟩, ⟨121, "DU/2007/331"⟩, ⟨122, "DU/2024/1237"⟩, ⟨122, "DU/1964/93"⟩, ⟨122, "DU/2007/331"⟩, ⟨217, "DU/1964/296"⟩, ⟨242, "DU/1964/296"⟩, ⟨243, "DU/2024/1237"⟩, ⟨243, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1212"⟩, ⟨27, "DU/2024/594"⟩, ⟨30, "DU/2024/1109"⟩, ⟨31, "DU/2024/559"⟩, ⟨56, "DU/2023/1550"⟩, ⟨122, "DU/2024/1061"⟩, ⟨243, "DU/2024/959"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_44

import PlLaw.Ext

/-! DU/2024/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2019/1781" => .obowiazujacy
  | "DU/2023/1355" => .uchylony
  | "DU/2023/1504" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/145" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1557" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/37" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/633" => .uchylony
  | "DU/2024/769" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2005/565"⟩, ⟨19, "DU/2024/1222"⟩, ⟨19, "DU/2024/1248"⟩, ⟨19, "DU/1997/555"⟩, ⟨83, "DU/1960/168"⟩, ⟨148, "DU/2019/1781"⟩, ⟨148, "DU/2018/1000"⟩, ⟨203, "DU/1990/179"⟩, ⟨206, "DU/2024/1089"⟩, ⟨206, "DU/2024/1222"⟩, ⟨206, "DU/2024/1248"⟩, ⟨206, "DU/2024/1473"⟩, ⟨206, "DU/2024/1562"⟩, ⟨206, "DU/1990/462"⟩, ⟨214, "DU/2024/854"⟩, ⟨214, "DU/2003/1176"⟩, ⟨217, "DU/2006/1043"⟩, ⟨224, "DU/2007/1170"⟩, ⟨228, "DU/2024/1222"⟩, ⟨228, "DU/2013/1650"⟩, ⟨291, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2024/1557"⟩, ⟨19, "DU/2024/37"⟩, ⟨83, "DU/2024/572"⟩, ⟨203, "DU/2024/145"⟩, ⟨206, "DU/2024/915"⟩, ⟨214, "DU/2023/1504"⟩, ⟨217, "DU/2024/633"⟩, ⟨224, "DU/2023/1355"⟩, ⟨228, "DU/2024/769"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1688

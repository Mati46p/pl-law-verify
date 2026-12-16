import PlLaw.Ext

/-! DU/2026/1605: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1605
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1291"⟩, ⟨7, "DU/1990/461"⟩, ⟨7, "DU/2006/1121"⟩, ⟨7, "DU/2009/666"⟩, ⟨7, "DU/2013/888"⟩, ⟨7, "DU/2015/1688"⟩, ⟨7, "DU/2023/28"⟩, ⟨7, "DU/2023/1130"⟩, ⟨11, "DU/1990/461"⟩, ⟨12, "DU/1991/464"⟩, ⟨14, "DU/2004/1291"⟩, ⟨15, "DU/1998/887"⟩, ⟨18, "DU/2006/1121"⟩, ⟨19, "DU/2004/1291"⟩, ⟨20, "DU/2004/1291"⟩, ⟨21, "DU/2008/634"⟩, ⟨24, "DU/2008/1459"⟩, ⟨25, "DU/2009/666"⟩, ⟨28, "DU/2011/1385"⟩, ⟨28, "DU/2004/1291"⟩, ⟨29, "DU/2013/21"⟩, ⟨35, "DU/2013/888"⟩, ⟨38, "DU/2013/1291"⟩, ⟨43, "DU/2015/978"⟩, ⟨43, "DU/2004/1291"⟩, ⟨44, "DU/2015/1688"⟩, ⟨48, "DU/2017/59"⟩, ⟨49, "DU/2022/1079"⟩, ⟨52, "DU/2023/28"⟩, ⟨55, "DU/2023/1130"⟩, ⟨56, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1605

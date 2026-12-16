import PlLaw.Ext

/-! DU/1982/147: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_147
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/278" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/363" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2011/1370" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2025/1669" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | "DU/2025/1793" => .obowiazujacy
  | "DU/2026/119" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨43, "DU/2011/1370"⟩, ⟨49, "DU/2021/1177"⟩, ⟨98, "DU/1995/439"⟩, ⟨120, "DU/1991/91"⟩, ⟨132, "DU/2018/1089"⟩, ⟨133, "DU/2018/1089"⟩, ⟨172, "DU/2021/1177"⟩, ⟨173, "DU/2018/1089"⟩, ⟨174, "DU/2018/1089"⟩, ⟨177, "DU/2018/1716"⟩, ⟨177, "DU/2005/1459"⟩, ⟨238, "DU/1997/939"⟩, ⟨344, "DU/2013/1289"⟩, ⟨365, "DU/1964/93"⟩, ⟨384, "DU/1964/94"⟩, ⟨385, "DU/1964/94"⟩, ⟨389, "DU/2003/363"⟩, ⟨390, "DU/2025/1792"⟩, ⟨391, "DU/2025/1793"⟩, ⟨392, "DU/2026/119"⟩, ⟨394, "DU/2025/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨386, "DU/1964/278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_147

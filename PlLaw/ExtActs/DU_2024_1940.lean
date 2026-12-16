import PlLaw.Ext

/-! DU/2024/1940: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1940
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨33, "DU/1990/95"⟩, ⟨38, "DU/1998/576"⟩, ⟨41, "DU/2003/717"⟩, ⟨46, "DU/2003/873"⟩, ⟨47, "DU/2004/880"⟩, ⟨55, "DU/2006/1200"⟩, ⟨56, "DU/2006/1592"⟩, ⟨59, "DU/2006/1658"⟩, ⟨68, "DU/2008/1227"⟩, ⟨80, "DU/2008/1459"⟩, ⟨101, "DU/2009/1070"⟩, ⟨134, "DU/2016/2259"⟩, ⟨137, "DU/2017/730"⟩, ⟨185, "DU/2018/1089"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1940

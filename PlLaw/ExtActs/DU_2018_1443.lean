import PlLaw.Ext

/-! DU/2018/1443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨75, "DU/1997/753"⟩, ⟨76, "DU/2002/1269"⟩, ⟨80, "DU/2009/157"⟩, ⟨99, "DU/2011/714"⟩, ⟨110, "DU/2016/177"⟩, ⟨126, "DU/2017/1139"⟩, ⟨127, "DU/2018/5"⟩, ⟨135, "DU/2018/771"⟩, ⟨144, "DU/1991/91"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1443

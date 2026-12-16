import PlLaw.Ext

/-! DU/2018/1716: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1716
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1964/93"⟩, ⟨16, "DU/1994/388"⟩, ⟨17, "DU/1920/178"⟩, ⟨18, "DU/1994/388"⟩, ⟨20, "DU/1997/44"⟩, ⟨21, "DU/2017/1529"⟩, ⟨56, "DU/1997/741"⟩, ⟨60, "DU/2018/646"⟩, ⟨67, "DU/2018/646"⟩, ⟨69, "DU/2018/646"⟩, ⟨80, "DU/2004/880"⟩, ⟨108, "DU/2014/1863"⟩, ⟨109, "DU/1974/117"⟩, ⟨110, "DU/1991/75"⟩, ⟨111, "DU/2004/2135"⟩, ⟨127, "DU/1994/414"⟩, ⟨148, "DU/1964/93"⟩, ⟨175, "DU/2024/1635"⟩, ⟨176, "DU/1997/741"⟩, ⟨177, "DU/2005/1459"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1716

import PlLaw.Ext

/-! DU/2014/40: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_40
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1419" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1989/104"⟩, ⟨37, "DU/1997/741"⟩, ⟨45, "DU/1964/93"⟩, ⟨59, "DU/1994/414"⟩, ⟨64, "DU/1964/296"⟩, ⟨73, "DU/2004/880"⟩, ⟨78, "DU/2009/1240"⟩, ⟨82, "DU/1997/741"⟩, ⟨83, "DU/1997/741"⟩, ⟨87, "DU/1964/93"⟩, ⟨89, "DU/1997/741"⟩, ⟨114, "DU/1981/58"⟩, ⟨121, "DU/1997/741"⟩, ⟨126, "DU/1981/58"⟩, ⟨137, "DU/1964/93"⟩, ⟨196, "DU/1964/296"⟩, ⟨201, "DU/1989/104"⟩, ⟨260, "DU/1989/104"⟩, ⟨271, "DU/1989/104"⟩, ⟨277, "DU/1989/104"⟩, ⟨278, "DU/1989/104"⟩, ⟨295, "DU/1964/93"⟩, ⟨302, "DU/1981/58"⟩, ⟨303, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨247, "DU/2005/1419"⟩, ⟨248, "DU/2005/1419"⟩, ⟨252, "DU/2005/1419"⟩, ⟨253, "DU/2005/1419"⟩, ⟨255, "DU/2005/1419"⟩, ⟨309, "DU/2005/1419"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_40

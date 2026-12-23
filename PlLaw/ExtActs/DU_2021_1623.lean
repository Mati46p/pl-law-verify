import PlLaw.Ext

/-! DU/2021/1623: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1623
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2204" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/735" => .uchylony
  | "DU/2021/1098" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1326" => .uchylony
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/1561" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2021/11"⟩, ⟨8, "DU/2021/234"⟩, ⟨8, "DU/2021/815"⟩, ⟨8, "DU/2021/1551"⟩, ⟨8, "DU/2021/1561"⟩, ⟨8, "DU/1997/741"⟩, ⟨13, "DU/2021/159"⟩, ⟨13, "DU/2021/255"⟩, ⟨13, "DU/2021/1551"⟩, ⟨13, "DU/2021/1561"⟩, ⟨13, "DU/2016/2259"⟩, ⟨14, "DU/2016/2259"⟩, ⟨19, "DU/2004/880"⟩, ⟨20, "DU/1995/78"⟩, ⟨30, "DU/2021/1177"⟩, ⟨30, "DU/1982/147"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2020/1990"⟩, ⟨13, "DU/2020/735"⟩, ⟨19, "DU/2021/1098"⟩, ⟨20, "DU/2021/1326"⟩, ⟨30, "DU/2019/2204"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1623

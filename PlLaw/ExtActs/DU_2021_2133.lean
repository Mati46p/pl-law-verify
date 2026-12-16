import PlLaw.Ext

/-! DU/2021/2133: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2133
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1997/939"⟩, ⟨18, "DU/1994/414"⟩, ⟨19, "DU/1994/414"⟩, ⟨20, "DU/1964/93"⟩, ⟨25, "DU/1997/776"⟩, ⟨27, "DU/2023/28"⟩, ⟨30, "DU/1994/388"⟩, ⟨31, "DU/2001/27"⟩, ⟨34, "DU/2001/733"⟩, ⟨38, "DU/2001/27"⟩, ⟨47, "DU/2021/1177"⟩, ⟨49, "DU/2023/1114"⟩, ⟨49, "DU/1997/940"⟩, ⟨57, "DU/2023/1114"⟩, ⟨60, "DU/2017/819"⟩, ⟨75, "DU/2021/1177"⟩, ⟨85, "DU/2017/819"⟩, ⟨92, "DU/1997/484"⟩, ⟨95, "DU/1983/207"⟩, ⟨112, "DU/1983/207"⟩, ⟨115, "DU/1994/414"⟩, ⟨122, "DU/1994/414"⟩, ⟨168, "DU/1997/553"⟩, ⟨173, "DU/1964/59"⟩, ⟨207, "DU/1994/414"⟩, ⟨214, "DU/1994/414"⟩, ⟨252, "DU/1997/553"⟩, ⟨259, "DU/1964/59"⟩, ⟨282, "DU/1994/414"⟩, ⟨316, "DU/1996/32"⟩, ⟨356, "DU/2023/1114"⟩, ⟨363, "DU/2023/1114"⟩, ⟨380, "DU/2023/1114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2133

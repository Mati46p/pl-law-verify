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
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1997/939"⟩, ⟨17, "DU/1994/414"⟩, ⟨18, "DU/1994/414"⟩, ⟨19, "DU/1964/93"⟩, ⟨23, "DU/1997/776"⟩, ⟨25, "DU/2023/28"⟩, ⟨28, "DU/1994/388"⟩, ⟨29, "DU/2001/27"⟩, ⟨32, "DU/2001/733"⟩, ⟨36, "DU/2001/27"⟩, ⟨45, "DU/2021/1177"⟩, ⟨47, "DU/2023/1114"⟩, ⟨47, "DU/1997/940"⟩, ⟨55, "DU/2023/1114"⟩, ⟨57, "DU/2017/819"⟩, ⟨59, "DU/2025/1077"⟩, ⟨71, "DU/2021/1177"⟩, ⟨81, "DU/2017/819"⟩, ⟨87, "DU/1997/484"⟩, ⟨90, "DU/1983/207"⟩, ⟨106, "DU/1983/207"⟩, ⟨109, "DU/1994/414"⟩, ⟨116, "DU/1994/414"⟩, ⟨159, "DU/1997/553"⟩, ⟨163, "DU/1964/59"⟩, ⟨197, "DU/1994/414"⟩, ⟨204, "DU/1994/414"⟩, ⟨241, "DU/1997/553"⟩, ⟨247, "DU/1964/59"⟩, ⟨269, "DU/1994/414"⟩, ⟨302, "DU/1996/32"⟩, ⟨341, "DU/2023/1114"⟩, ⟨347, "DU/2023/1114"⟩, ⟨348, "DU/2009/1240"⟩, ⟨365, "DU/2023/1114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2133

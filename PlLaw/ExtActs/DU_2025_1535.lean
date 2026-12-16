import PlLaw.Ext

/-! DU/2025/1535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/234"⟩, ⟨65, "DU/1997/553"⟩, ⟨127, "DU/1991/131"⟩, ⟨130, "DU/2021/234"⟩, ⟨135, "DU/2021/234"⟩, ⟨137, "DU/2021/234"⟩, ⟨142, "DU/1994/414"⟩, ⟨143, "DU/1997/348"⟩, ⟨145, "DU/2015/478"⟩, ⟨148, "DU/1998/576"⟩, ⟨149, "DU/2008/1227"⟩, ⟨150, "DU/2015/478"⟩, ⟨152, "DU/2011/1368"⟩, ⟨167, "DU/2015/478"⟩, ⟨210, "DU/2021/234"⟩, ⟨226, "DU/2015/1569"⟩, ⟨227, "DU/2017/1566"⟩, ⟨228, "DU/2023/1762"⟩, ⟨275, "DU/1995/439"⟩, ⟨331, "DU/1991/131"⟩, ⟨331, "DU/1998/576"⟩, ⟨331, "DU/2011/1368"⟩, ⟨331, "DU/2023/1762"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1535

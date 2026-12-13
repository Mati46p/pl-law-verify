import PlLaw.Ext

/-! DU/2021/1873: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1873
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2020/2243" => .uchylony
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/144" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1561" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1648" => .obowiazujacy
  | "DU/2021/1854" => .uchylony
  | "DU/2021/491" => .uchylony
  | "DU/2021/610" => .uchylony
  | "DU/2021/716" => .uchylony
  | "DU/2021/741" => .uchylony
  | "DU/2021/779" => .uchylony
  | "DU/2021/784" => .obowiazujacy
  | "DU/2021/868" => .obowiazujacy
  | "DU/2021/922" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1093"⟩, ⟨0, "DU/2015/478"⟩, ⟨88, "DU/2021/1561"⟩, ⟨88, "DU/1991/464"⟩, ⟨89, "DU/1997/44"⟩, ⟨90, "DU/2021/868"⟩, ⟨90, "DU/2021/1093"⟩, ⟨90, "DU/2021/1505"⟩, ⟨90, "DU/2021/1642"⟩, ⟨90, "DU/1997/348"⟩, ⟨95, "DU/2021/784"⟩, ⟨95, "DU/2021/922"⟩, ⟨95, "DU/2003/717"⟩, ⟨108, "DU/2021/784"⟩, ⟨108, "DU/2021/1648"⟩, ⟨108, "DU/2013/21"⟩, ⟨127, "DU/2018/9"⟩, ⟨138, "DU/2021/1093"⟩, ⟨138, "DU/2019/42"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/610"⟩, ⟨88, "DU/2020/2243"⟩, ⟨89, "DU/2021/491"⟩, ⟨90, "DU/2021/716"⟩, ⟨95, "DU/2021/741"⟩, ⟨108, "DU/2021/779"⟩, ⟨127, "DU/2021/1854"⟩, ⟨138, "DU/2021/144"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1873

import PlLaw.Ext

/-! DU/2018/2077: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2077
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1149" => .obowiazujacy
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1387" => .obowiazujacy
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/1481" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1600" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/475" => .uchylony
  | "DU/2018/618" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/911"⟩, ⟨0, "DU/1971/114"⟩, ⟨11, "DU/1990/179"⟩, ⟨12, "DU/1997/553"⟩, ⟨13, "DU/2018/1039"⟩, ⟨13, "DU/2018/1387"⟩, ⟨13, "DU/2018/1467"⟩, ⟨13, "DU/2018/1481"⟩, ⟨13, "DU/2001/1148"⟩, ⟨21, "DU/2018/1149"⟩, ⟨21, "DU/2018/1544"⟩, ⟨21, "DU/2018/1629"⟩, ⟨21, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/618"⟩, ⟨11, "DU/2017/2067"⟩, ⟨12, "DU/2018/1600"⟩, ⟨13, "DU/2018/475"⟩, ⟨21, "DU/2018/1265"⟩, ⟨21, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2077

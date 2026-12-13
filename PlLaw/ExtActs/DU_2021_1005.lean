import PlLaw.Ext

/-! DU/2021/1005: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1005
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/360" => .uchylony
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/41" => .obowiazujacy
  | "DU/2021/457" => .uchylony
  | "DU/2021/54" => .obowiazujacy
  | "DU/2021/670" => .uchylony
  | "DU/2021/720" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/919" => .uchylony
  | "DU/2021/952" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/802"⟩, ⟨0, "DU/1994/627"⟩, ⟨24, "DU/2020/1492"⟩, ⟨24, "DU/2020/2320"⟩, ⟨24, "DU/2021/11"⟩, ⟨24, "DU/2021/41"⟩, ⟨24, "DU/2021/802"⟩, ⟨24, "DU/1966/151"⟩, ⟨29, "DU/2020/471"⟩, ⟨29, "DU/2020/1087"⟩, ⟨29, "DU/2020/2338"⟩, ⟨29, "DU/2021/54"⟩, ⟨29, "DU/2021/720"⟩, ⟨29, "DU/1985/60"⟩, ⟨58, "DU/2020/956"⟩, ⟨58, "DU/2020/1610"⟩, ⟨58, "DU/2020/2112"⟩, ⟨58, "DU/2020/2320"⟩, ⟨58, "DU/1990/179"⟩, ⟨61, "DU/1997/926"⟩, ⟨62, "DU/2001/1148"⟩, ⟨63, "DU/2001/1371"⟩, ⟨75, "DU/2021/952"⟩, ⟨75, "DU/2005/565"⟩, ⟨88, "DU/2020/1087"⟩, ⟨108, "DU/2011/1387"⟩, ⟨131, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2268"⟩, ⟨24, "DU/2020/1427"⟩, ⟨29, "DU/2020/470"⟩, ⟨58, "DU/2020/360"⟩, ⟨61, "DU/2020/1325"⟩, ⟨62, "DU/2021/457"⟩, ⟨63, "DU/2021/919"⟩, ⟨75, "DU/2021/670"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1005

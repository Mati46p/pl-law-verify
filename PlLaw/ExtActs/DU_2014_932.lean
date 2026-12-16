import PlLaw.Ext

/-! DU/2014/932: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_932
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/903" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2013/716" => .uchylony
  | "DU/2014/932" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1643" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/2345" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2022/25" => .obowiazujacy
  | "DU/2022/268" => .uchylony
  | "DU/2022/275" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/25"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/932"⟩, ⟨1, "DU/2022/25"⟩, ⟨8, "DU/2022/275"⟩, ⟨8, "DU/2022/583"⟩, ⟨8, "DU/2022/655"⟩, ⟨8, "DU/2022/682"⟩, ⟨8, "DU/2022/807"⟩, ⟨8, "DU/2019/1214"⟩, ⟨8, "DU/2018/1668"⟩, ⟨34, "DU/2021/2105"⟩, ⟨34, "DU/2021/2106"⟩, ⟨34, "DU/1994/591"⟩, ⟨35, "DU/1994/591"⟩, ⟨36, "DU/1994/591"⟩, ⟨37, "DU/1994/591"⟩, ⟨38, "DU/1994/591"⟩, ⟨40, "DU/2021/2447"⟩, ⟨40, "DU/1997/553"⟩, ⟨41, "DU/1994/591"⟩, ⟨43, "DU/1997/553"⟩, ⟨177, "DU/1964/296"⟩, ⟨243, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1643"⟩, ⟨8, "DU/2022/268"⟩, ⟨8, "DU/2022/574"⟩, ⟨34, "DU/2021/217"⟩, ⟨40, "DU/2021/2345"⟩, ⟨177, "DU/2021/1805"⟩, ⟨245, "DU/2013/716"⟩, ⟨245, "DU/1999/903"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_932

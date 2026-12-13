import PlLaw.Ext

/-! DU/2021/1728: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1728
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1940" => .uchylony
  | "DU/2020/1123" => .uchylony
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/360" => .uchylony
  | "DU/2020/638" => .uchylony
  | "DU/2020/956" => .obowiazujacy
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1486" => .uchylony
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/372" => .uchylony
  | "DU/2021/464" => .obowiazujacy
  | "DU/2021/575" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/956"⟩, ⟨0, "DU/2020/1610"⟩, ⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/1005"⟩, ⟨0, "DU/1990/179"⟩, ⟨5, "DU/1990/462"⟩, ⟨9, "DU/2020/1610"⟩, ⟨9, "DU/2020/2112"⟩, ⟨9, "DU/2021/464"⟩, ⟨9, "DU/1991/400"⟩, ⟨12, "DU/2021/1718"⟩, ⟨12, "DU/1997/724"⟩, ⟨13, "DU/2010/523"⟩, ⟨21, "DU/2018/138"⟩, ⟨25, "DU/2018/729"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/360"⟩, ⟨4, "DU/2021/372"⟩, ⟨4, "DU/1967/220"⟩, ⟨5, "DU/2021/1486"⟩, ⟨9, "DU/2020/1123"⟩, ⟨12, "DU/2020/638"⟩, ⟨13, "DU/2021/1064"⟩, ⟨21, "DU/2021/575"⟩, ⟨25, "DU/2019/1940"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1728

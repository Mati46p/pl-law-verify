import PlLaw.Ext

/-! DU/2022/646: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_646
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2008/634" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2019/1505" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/2114" => .uchylony
  | "DU/2022/219" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/24"⟩, ⟨0, "DU/2022/88"⟩, ⟨0, "DU/2008/634"⟩, ⟨39, "DU/1991/350"⟩, ⟨40, "DU/2021/1901"⟩, ⟨40, "DU/2021/1927"⟩, ⟨41, "DU/2022/219"⟩, ⟨44, "DU/2021/1162"⟩, ⟨44, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1505"⟩, ⟨39, "DU/2021/1128"⟩, ⟨40, "DU/2021/1672"⟩, ⟨40, "DU/2003/1966"⟩, ⟨41, "DU/2021/2114"⟩, ⟨41, "DU/2015/308"⟩, ⟨44, "DU/2020/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_646

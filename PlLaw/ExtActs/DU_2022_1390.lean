import PlLaw.Ext

/-! DU/2022/1390: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1390
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2017/1902" => .uchylony
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1969" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1233" => .uchylony
  | "DU/2021/1354" => .uchylony
  | "DU/2021/1893" => .uchylony
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2368"⟩, ⟨0, "DU/2021/2469"⟩, ⟨0, "DU/2022/350"⟩, ⟨0, "DU/2022/807"⟩, ⟨0, "DU/2022/847"⟩, ⟨0, "DU/1997/943"⟩, ⟨4, "DU/2022/807"⟩, ⟨4, "DU/2022/1079"⟩, ⟨4, "DU/2018/1089"⟩, ⟨17, "DU/2021/1162"⟩, ⟨17, "DU/2022/655"⟩, ⟨17, "DU/1974/141"⟩, ⟨19, "DU/2003/844"⟩, ⟨20, "DU/2021/2447"⟩, ⟨20, "DU/2021/2448"⟩, ⟨20, "DU/2022/655"⟩, ⟨20, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1893"⟩, ⟨1, "DU/2017/1902"⟩, ⟨4, "DU/2021/1354"⟩, ⟨17, "DU/2020/1320"⟩, ⟨19, "DU/2018/1969"⟩, ⟨20, "DU/2021/1233"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1390

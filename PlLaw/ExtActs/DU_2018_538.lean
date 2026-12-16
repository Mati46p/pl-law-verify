import PlLaw.Ext

/-! DU/2018/538: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_538
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2018/538" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/342" => .uchylony
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/998" => .uchylony
  | "DU/2024/104" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/538"⟩, ⟨0, "DU/2023/1586"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2018/538"⟩, ⟨3, "DU/2023/1586"⟩, ⟨39, "DU/2005/114"⟩, ⟨40, "DU/2023/497"⟩, ⟨40, "DU/2023/1195"⟩, ⟨40, "DU/2023/1872"⟩, ⟨40, "DU/2006/1592"⟩, ⟨41, "DU/2006/1592"⟩, ⟨42, "DU/1974/141"⟩, ⟨51, "DU/2006/1592"⟩, ⟨72, "DU/2019/2136"⟩, ⟨72, "DU/2000/306"⟩, ⟨124, "DU/1974/141"⟩, ⟨128, "DU/1974/141"⟩, ⟨168, "DU/2023/1586"⟩, ⟨168, "DU/1994/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/2024/104"⟩, ⟨40, "DU/2023/342"⟩, ⟨42, "DU/2023/1465"⟩, ⟨168, "DU/2023/998"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_538

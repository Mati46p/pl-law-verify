import PlLaw.Ext

/-! DU/2022/1117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/636" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2019/1384" => .uchylony
  | "DU/2020/1861" => .uchylony
  | "DU/2021/1331" => .uchylony
  | "DU/2021/2068" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1668"⟩, ⟨3, "DU/2001/636"⟩, ⟨8, "DU/2022/807"⟩, ⟨8, "DU/2022/1079"⟩, ⟨8, "DU/2010/616"⟩, ⟨9, "DU/2022/1079"⟩, ⟨9, "DU/2010/617"⟩, ⟨10, "DU/2021/2338"⟩, ⟨10, "DU/2015/266"⟩, ⟨16, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/574"⟩, ⟨3, "DU/2021/2068"⟩, ⟨8, "DU/2020/1861"⟩, ⟨9, "DU/2019/1384"⟩, ⟨10, "DU/2021/1331"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1117

import PlLaw.Ext

/-! DU/2022/2015: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2015
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/55" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/2352" => .uchylony
  | "DU/2020/1419" => .uchylony
  | "DU/2020/481" => .uchylony
  | "DU/2021/276" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2014" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1539"⟩, ⟨37, "DU/2001/353"⟩, ⟨66, "DU/2016/1947"⟩, ⟨71, "DU/2022/24"⟩, ⟨71, "DU/2022/764"⟩, ⟨71, "DU/2022/1079"⟩, ⟨71, "DU/2022/1370"⟩, ⟨71, "DU/2022/1846"⟩, ⟨71, "DU/2017/623"⟩, ⟨72, "DU/2022/24"⟩, ⟨92, "DU/2022/2014"⟩, ⟨107, "DU/2022/1137"⟩, ⟨107, "DU/2022/1488"⟩, ⟨107, "DU/2022/1967"⟩, ⟨107, "DU/2009/11"⟩, ⟨109, "DU/2009/11"⟩, ⟨110, "DU/2009/11"⟩, ⟨114, "DU/2022/1855"⟩, ⟨114, "DU/1996/55"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1419"⟩, ⟨37, "DU/2018/2352"⟩, ⟨66, "DU/2022/813"⟩, ⟨71, "DU/2020/481"⟩, ⟨107, "DU/2022/143"⟩, ⟨114, "DU/2021/276"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2015

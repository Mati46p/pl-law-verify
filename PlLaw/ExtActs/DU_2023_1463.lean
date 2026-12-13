import PlLaw.Ext

/-! DU/2023/1463: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1463
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2019/1314" => .uchylony
  | "DU/2022/2061" => .uchylony
  | "DU/2022/2329" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1351" => .uchylony
  | "DU/2023/170" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/40" => .uchylony
  | "DU/2023/438" => .uchylony
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/788" => .uchylony
  | "DU/2023/790" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/572"⟩, ⟨0, "DU/1990/95"⟩, ⟨1, "DU/2023/1114"⟩, ⟨1, "DU/1995/654"⟩, ⟨20, "DU/2023/1113"⟩, ⟨20, "DU/1997/741"⟩, ⟨37, "DU/2000/959"⟩, ⟨42, "DU/2023/967"⟩, ⟨42, "DU/1991/464"⟩, ⟨45, "DU/2001/27"⟩, ⟨46, "DU/2005/1459"⟩, ⟨55, "DU/2006/1844"⟩, ⟨108, "DU/2015/1322"⟩, ⟨109, "DU/2018/1540"⟩, ⟨110, "DU/1995/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/40"⟩, ⟨1, "DU/2023/790"⟩, ⟨20, "DU/2023/344"⟩, ⟨37, "DU/2023/170"⟩, ⟨42, "DU/2022/2329"⟩, ⟨45, "DU/2023/438"⟩, ⟨46, "DU/2019/1314"⟩, ⟨55, "DU/2023/788"⟩, ⟨108, "DU/2022/2061"⟩, ⟨109, "DU/2023/1351"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1463

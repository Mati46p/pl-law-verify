import PlLaw.Ext

/-! DU/2000/856: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_856
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/13" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2016/1752" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1439" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/497" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/856"⟩, ⟨1, "DU/2024/834"⟩, ⟨15, "DU/2022/1439"⟩, ⟨15, "DU/1989/10"⟩, ⟨35, "DU/1989/10"⟩, ⟨36, "DU/1992/86"⟩, ⟨37, "DU/1982/13"⟩, ⟨45, "DU/2024/863"⟩, ⟨45, "DU/2024/1243"⟩, ⟨45, "DU/2024/1615"⟩, ⟨45, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1752"⟩, ⟨17, "DU/1994/196"⟩, ⟨17, "DU/1980/6"⟩, ⟨18, "DU/1974/230"⟩, ⟨36, "DU/2023/2805"⟩, ⟨42, "DU/2005/1947"⟩, ⟨42, "DU/1994/96"⟩, ⟨45, "DU/2024/497"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_856

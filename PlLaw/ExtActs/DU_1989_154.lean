import PlLaw.Ext

/-! DU/1989/154: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_154
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/808" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1946/17" => .obowiazujacy
  | "DU/1946/389" => .uchylony
  | "DU/1946/394" => .obowiazujacy
  | "DU/1949/335" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1950/98" => .uchylony
  | "DU/1952/172" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1957/6" => .uchylony
  | "DU/1958/224" => .uchylony
  | "DU/1964/59" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1347" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1989/154"⟩, ⟨1, "DU/2022/1700"⟩, ⟨107, "DU/1964/59"⟩, ⟨325, "DU/1950/87"⟩, ⟨325, "DU/1950/111"⟩, ⟨345, "DU/1945/279"⟩, ⟨352, "DU/1946/17"⟩, ⟨352, "DU/1946/394"⟩, ⟨413, "DU/1989/104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1347"⟩, ⟨325, "DU/1969/95"⟩, ⟨326, "DU/1952/172"⟩, ⟨326, "DU/1957/3"⟩, ⟨341, "DU/1950/98"⟩, ⟨352, "DU/1946/389"⟩, ⟨352, "DU/1958/224"⟩, ⟨352, "DU/1969/95"⟩, ⟨400, "DU/1957/6"⟩, ⟨412, "DU/1957/6"⟩, ⟨413, "DU/1932/808"⟩, ⟨414, "DU/1949/335"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_154

import PlLaw.Ext

/-! DU/1994/323: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_323
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/613" => .uchylony
  | "DU/1945/271" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/272" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1952/172" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1964/59" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/43" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1435" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2745" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/323"⟩, ⟨1, "DU/2022/1700"⟩, ⟨13, "DU/2022/1700"⟩, ⟨13, "DU/1989/155"⟩, ⟨44, "DU/1964/59"⟩, ⟨47, "DU/1989/155"⟩, ⟨111, "DU/2022/2640"⟩, ⟨111, "DU/2022/2745"⟩, ⟨111, "DU/2023/185"⟩, ⟨111, "DU/1992/86"⟩, ⟨138, "DU/1950/87"⟩, ⟨140, "DU/1945/279"⟩, ⟨150, "DU/1990/191"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/43"⟩, ⟨13, "DU/2022/1435"⟩, ⟨111, "DU/2022/2587"⟩, ⟨129, "DU/1936/613"⟩, ⟨129, "DU/1945/271"⟩, ⟨129, "DU/1947/272"⟩, ⟨131, "DU/1952/172"⟩, ⟨131, "DU/1957/3"⟩, ⟨181, "DU/1936/613"⟩, ⟨181, "DU/1945/271"⟩, ⟨181, "DU/1947/272"⟩, ⟨182, "DU/1947/272"⟩, ⟨182, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_323

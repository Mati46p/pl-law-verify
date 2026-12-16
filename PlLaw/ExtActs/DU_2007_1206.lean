import PlLaw.Ext

/-! DU/2007/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2017/2070" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/287" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2581"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/1206"⟩, ⟨1, "DU/2022/2581"⟩, ⟨6, "DU/2022/2337"⟩, ⟨6, "DU/2022/2339"⟩, ⟨6, "DU/2023/326"⟩, ⟨6, "DU/1964/93"⟩, ⟨16, "DU/2021/2105"⟩, ⟨16, "DU/2022/2337"⟩, ⟨16, "DU/2022/2581"⟩, ⟨16, "DU/2014/827"⟩, ⟨28, "DU/1993/211"⟩, ⟨51, "DU/2014/827"⟩, ⟨130, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2070"⟩, ⟨6, "DU/2022/1360"⟩, ⟨16, "DU/2020/287"⟩, ⟨28, "DU/2022/1233"⟩, ⟨130, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1206

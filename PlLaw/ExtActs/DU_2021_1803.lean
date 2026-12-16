import PlLaw.Ext

/-! DU/2021/1803: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1803
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2139" => .uchylony
  | "DU/2020/2211" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1803" => .obowiazujacy
  | "DU/2021/2191" => .obowiazujacy
  | "DU/2021/2317" => .obowiazujacy
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2022/295" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1803"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2021/2191"⟩, ⟨2, "DU/2021/2349"⟩, ⟨4, "DU/2021/2191"⟩, ⟨5, "DU/2021/2349"⟩, ⟨7, "DU/2021/1612"⟩, ⟨7, "DU/1997/884"⟩, ⟨8, "DU/2021/1641"⟩, ⟨8, "DU/2021/2317"⟩, ⟨8, "DU/2017/2361"⟩, ⟨8, "DU/1997/884"⟩, ⟨13, "DU/1990/461"⟩, ⟨18, "DU/2002/1955"⟩, ⟨22, "DU/2002/1955"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2020/2211"⟩, ⟨8, "DU/2020/2139"⟩, ⟨13, "DU/2022/295"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1803

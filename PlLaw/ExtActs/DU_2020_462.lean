import PlLaw.Ext

/-! DU/2020/462: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_462
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2017/510" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/2475" => .uchylony
  | "DU/2019/710" => .uchylony
  | "DU/2020/292" => .uchylony
  | "DU/2020/400" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/789"⟩, ⟨44, "DU/1964/296"⟩, ⟨45, "DU/1990/191"⟩, ⟨46, "DU/2020/400"⟩, ⟨46, "DU/2000/948"⟩, ⟨57, "DU/2019/1123"⟩, ⟨57, "DU/2006/61"⟩, ⟨62, "DU/2019/2493"⟩, ⟨62, "DU/2020/400"⟩, ⟨62, "DU/2011/13"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/710"⟩, ⟨44, "DU/2019/1460"⟩, ⟨46, "DU/2020/292"⟩, ⟨57, "DU/2017/510"⟩, ⟨62, "DU/2019/2475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_462

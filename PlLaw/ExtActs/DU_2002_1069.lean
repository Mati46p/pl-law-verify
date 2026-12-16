import PlLaw.Ext

/-! DU/2002/1069: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1069
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2016/1874" => .uchylony
  | "DU/2016/65" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1513" => .uchylony
  | "DU/2019/1673" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/220" => .uchylony
  | "DU/2020/256" => .uchylony
  | "DU/2020/75" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1069"⟩, ⟨1, "DU/2019/730"⟩, ⟨36, "DU/2019/1673"⟩, ⟨36, "DU/2019/2020"⟩, ⟨36, "DU/1982/124"⟩, ⟨36, "DU/1982/145"⟩, ⟨52, "DU/1982/124"⟩, ⟨98, "DU/1982/124"⟩, ⟨108, "DU/1960/168"⟩, ⟨113, "DU/1982/124"⟩, ⟨157, "DU/2016/65"⟩, ⟨187, "DU/1982/124"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1874"⟩, ⟨36, "DU/2019/1513"⟩, ⟨36, "DU/2020/75"⟩, ⟨108, "DU/2020/256"⟩, ⟨157, "DU/2020/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1069

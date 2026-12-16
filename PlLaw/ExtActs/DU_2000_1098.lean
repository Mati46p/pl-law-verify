import PlLaw.Ext

/-! DU/2000/1098: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1098
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/561" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1098" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2036" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1933" => .uchylony
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/343" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/261"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/1098"⟩, ⟨1, "DU/2023/261"⟩, ⟨12, "DU/2016/2259"⟩, ⟨13, "DU/1996/561"⟩, ⟨31, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2036"⟩, ⟨12, "DU/2021/1933"⟩, ⟨13, "DU/2023/343"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1098

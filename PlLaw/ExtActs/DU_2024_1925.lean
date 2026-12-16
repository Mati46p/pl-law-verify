import PlLaw.Ext

/-! DU/2024/1925: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1925
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2000/306"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/2009/1240"⟩, ⟨5, "DU/2019/1123"⟩, ⟨7, "DU/2007/1379"⟩, ⟨10, "DU/2000/1037"⟩, ⟨21, "DU/2009/1240"⟩, ⟨28, "DU/2016/2259"⟩, ⟨29, "DU/2009/1240"⟩, ⟨47, "DU/2009/1240"⟩, ⟨49, "DU/2009/1240"⟩, ⟨52, "DU/2009/1240"⟩, ⟨57, "DU/2017/2203"⟩, ⟨58, "DU/2018/1668"⟩, ⟨59, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1925

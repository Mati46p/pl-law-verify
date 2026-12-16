import PlLaw.Ext

/-! DU/2021/1080: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1080
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/55"⟩, ⟨53, "DU/2003/535"⟩, ⟨132, "DU/2005/1398"⟩, ⟨133, "DU/2007/850"⟩, ⟨136, "DU/2015/978"⟩, ⟨197, "DU/2018/398"⟩, ⟨203, "DU/2020/1086"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1080

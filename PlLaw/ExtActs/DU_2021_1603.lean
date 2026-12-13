import PlLaw.Ext

/-! DU/2021/1603: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1603
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/983" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2015/1888" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2018/1026" => .uchylony
  | "DU/2018/945" => .uchylony
  | "DU/2019/1430" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2021/182" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/904" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/983"⟩, ⟨34, "DU/2019/2020"⟩, ⟨34, "DU/2021/255"⟩, ⟨34, "DU/2004/386"⟩, ⟨47, "DU/2004/897"⟩, ⟨64, "DU/2021/904"⟩, ⟨64, "DU/2015/349"⟩, ⟨65, "DU/2015/1888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1026"⟩, ⟨34, "DU/2018/945"⟩, ⟨47, "DU/2019/1430"⟩, ⟨64, "DU/2021/182"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1603

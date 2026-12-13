import PlLaw.Ext

/-! DU/2021/187: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_187
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1158" => .uchylony
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2126" => .uchylony
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1208" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/971" => .uchylony
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/695"⟩, ⟨0, "DU/2020/1298"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/54"⟩, ⟨0, "DU/1960/168"⟩, ⟨1, "DU/2000/580"⟩, ⟨12, "DU/2001/1189"⟩, ⟨13, "DU/2015/238"⟩, ⟨14, "DU/2018/398"⟩, ⟨21, "DU/2020/875"⟩, ⟨21, "DU/2020/1086"⟩, ⟨21, "DU/2020/2320"⟩, ⟨21, "DU/2018/723"⟩, ⟨22, "DU/2019/1655"⟩, ⟨22, "DU/2019/2020"⟩, ⟨22, "DU/2019/2217"⟩, ⟨22, "DU/2020/288"⟩, ⟨22, "DU/2020/2123"⟩, ⟨22, "DU/2021/159"⟩, ⟨23, "DU/2019/1798"⟩, ⟨23, "DU/2020/288"⟩, ⟨23, "DU/2020/875"⟩, ⟨23, "DU/2020/1086"⟩, ⟨26, "DU/2020/288"⟩, ⟨26, "DU/2020/875"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/256"⟩, ⟨1, "DU/2019/1158"⟩, ⟨12, "DU/2019/2126"⟩, ⟨13, "DU/2020/1208"⟩, ⟨21, "DU/2020/971"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_187

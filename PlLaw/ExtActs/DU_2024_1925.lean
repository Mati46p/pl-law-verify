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
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2020/1907" => .obowiazujacy
  | "DU/2024/1198" => .uchylony
  | "DU/2024/125" => .uchylony
  | "DU/2024/1383" => .uchylony
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1571" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1756" => .obowiazujacy
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/1823" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/402" => .uchylony
  | "DU/2024/754" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | "DU/2024/986" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1907"⟩, ⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2019/2136"⟩, ⟨1, "DU/2000/306"⟩, ⟨2, "DU/2024/1871"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/2024/1572"⟩, ⟨3, "DU/2024/1717"⟩, ⟨3, "DU/2024/1756"⟩, ⟨3, "DU/2024/1907"⟩, ⟨3, "DU/2009/1240"⟩, ⟨5, "DU/2024/1572"⟩, ⟨5, "DU/2019/1123"⟩, ⟨7, "DU/2007/1379"⟩, ⟨10, "DU/2024/18"⟩, ⟨10, "DU/2024/96"⟩, ⟨10, "DU/2000/1037"⟩, ⟨21, "DU/2009/1240"⟩, ⟨28, "DU/2024/834"⟩, ⟨28, "DU/2024/1823"⟩, ⟨28, "DU/2024/1897"⟩, ⟨28, "DU/2016/2259"⟩, ⟨29, "DU/2009/1240"⟩, ⟨41, "DU/2009/1240"⟩, ⟨47, "DU/2009/1240"⟩, ⟨50, "DU/2009/1240"⟩, ⟨55, "DU/2024/1562"⟩, ⟨55, "DU/2024/1572"⟩, ⟨55, "DU/2017/2203"⟩, ⟨56, "DU/2024/1871"⟩, ⟨56, "DU/2024/1897"⟩, ⟨56, "DU/2018/1668"⟩, ⟨57, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2024/986"⟩, ⟨3, "DU/2024/1530"⟩, ⟨5, "DU/2024/402"⟩, ⟨7, "DU/2024/1383"⟩, ⟨28, "DU/2024/125"⟩, ⟨55, "DU/2024/754"⟩, ⟨56, "DU/2024/1571"⟩, ⟨57, "DU/2024/1198"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1925

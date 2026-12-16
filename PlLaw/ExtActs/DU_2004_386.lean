import PlLaw.Ext

/-! DU/2004/386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1997/951" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1322" => .uchylony
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2002/1086" => .uchylony
  | "DU/2003/923" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2132" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/931" => .uchylony
  | "DU/2023/287" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/872" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/386"⟩, ⟨1, "DU/2023/412"⟩, ⟨24, "DU/2023/803"⟩, ⟨24, "DU/1960/168"⟩, ⟨26, "DU/1960/168"⟩, ⟨84, "DU/2016/1947"⟩, ⟨291, "DU/2023/588"⟩, ⟨291, "DU/2006/1225"⟩, ⟨291, "DU/2006/127"⟩, ⟨318, "DU/2022/1812"⟩, ⟨318, "DU/2022/1933"⟩, ⟨318, "DU/2022/2185"⟩, ⟨318, "DU/2023/412"⟩, ⟨318, "DU/2023/825"⟩, ⟨318, "DU/2019/2019"⟩, ⟨340, "DU/2022/1370"⟩, ⟨340, "DU/2023/412"⟩, ⟨340, "DU/2023/588"⟩, ⟨340, "DU/2004/76"⟩, ⟨341, "DU/2023/412"⟩, ⟨396, "DU/2004/76"⟩, ⟨485, "DU/2004/535"⟩, ⟨486, "DU/2004/535"⟩, ⟨487, "DU/2004/535"⟩, ⟨490, "DU/2004/535"⟩, ⟨491, "DU/2004/535"⟩, ⟨504, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/287"⟩, ⟨24, "DU/2023/775"⟩, ⟨84, "DU/2023/615"⟩, ⟨291, "DU/2022/2132"⟩, ⟨291, "DU/2023/872"⟩, ⟨318, "DU/2022/1710"⟩, ⟨485, "DU/2022/931"⟩, ⟨504, "DU/2022/1124"⟩, ⟨520, "DU/1997/951"⟩, ⟨520, "DU/1990/223"⟩, ⟨521, "DU/2001/83"⟩, ⟨521, "DU/2004/177"⟩, ⟨522, "DU/2001/810"⟩, ⟨522, "DU/2001/1322"⟩, ⟨522, "DU/2002/1086"⟩, ⟨522, "DU/2003/923"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_386

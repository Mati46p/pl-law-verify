import PlLaw.Ext

/-! DU/2022/91: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_91
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2019/1472" => .uchylony
  | "DU/2019/1598" => .uchylony
  | "DU/2020/2207" => .uchylony
  | "DU/2021/1100" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1923" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2021/2317" => .obowiazujacy
  | "DU/2021/2354" => .uchylony
  | "DU/2021/2445" => .uchylony
  | "DU/2021/735" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨62, "DU/2000/1118"⟩, ⟨63, "DU/2021/1162"⟩, ⟨63, "DU/2021/1621"⟩, ⟨63, "DU/2021/2317"⟩, ⟨69, "DU/2013/1650"⟩, ⟨94, "DU/2004/2135"⟩, ⟨97, "DU/2006/1635"⟩, ⟨98, "DU/2007/1280"⟩, ⟨117, "DU/2021/1491"⟩, ⟨117, "DU/2021/2052"⟩, ⟨117, "DU/1960/168"⟩, ⟨135, "DU/2002/1679"⟩, ⟨162, "DU/1960/168"⟩, ⟨163, "DU/1960/168"⟩, ⟨164, "DU/1960/168"⟩, ⟨165, "DU/1960/168"⟩, ⟨170, "DU/1960/168"⟩, ⟨174, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2354"⟩, ⟨62, "DU/2019/1472"⟩, ⟨63, "DU/2021/1100"⟩, ⟨63, "DU/2021/2270"⟩, ⟨63, "DU/2021/2445"⟩, ⟨63, "DU/2004/1001"⟩, ⟨94, "DU/2021/1285"⟩, ⟨97, "DU/2021/1923"⟩, ⟨98, "DU/2019/1598"⟩, ⟨117, "DU/2021/735"⟩, ⟨135, "DU/2020/2207"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_91

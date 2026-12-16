import PlLaw.Ext

/-! DU/2014/1863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/2424" => .uchylony
  | "DU/2023/571" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1275" => .uchylony
  | "DU/2024/1283" => .uchylony
  | "DU/2024/152" => .uchylony
  | "DU/2024/177" => .uchylony
  | "DU/2024/422" => .uchylony
  | "DU/2024/633" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/769" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/858"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/1863"⟩, ⟨1, "DU/2024/858"⟩, ⟨10, "DU/2023/1234"⟩, ⟨18, "DU/2024/742"⟩, ⟨18, "DU/2024/743"⟩, ⟨18, "DU/2024/858"⟩, ⟨18, "DU/2011/887"⟩, ⟨30, "DU/2024/1222"⟩, ⟨30, "DU/2013/1650"⟩, ⟨31, "DU/2006/1043"⟩, ⟨54, "DU/2023/1234"⟩, ⟨66, "DU/2011/887"⟩, ⟨80, "DU/2024/1222"⟩, ⟨80, "DU/2016/1579"⟩, ⟨102, "DU/2011/887"⟩, ⟨165, "DU/2024/858"⟩, ⟨165, "DU/2011/814"⟩, ⟨205, "DU/2024/834"⟩, ⟨205, "DU/2003/873"⟩, ⟨315, "DU/2004/593"⟩, ⟨316, "DU/2004/593"⟩, ⟨317, "DU/2004/593"⟩, ⟨318, "DU/2004/593"⟩, ⟨319, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/2424"⟩, ⟨10, "DU/2024/1275"⟩, ⟨18, "DU/2024/177"⟩, ⟨30, "DU/2024/769"⟩, ⟨31, "DU/2024/633"⟩, ⟨80, "DU/2024/422"⟩, ⟨165, "DU/2024/152"⟩, ⟨205, "DU/2023/571"⟩, ⟨315, "DU/2024/1283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1863

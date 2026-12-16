import PlLaw.Ext

/-! DU/2018/1480: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1480
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/324" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/402" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/728" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1523"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/1480"⟩, ⟨1, "DU/2023/1523"⟩, ⟨15, "DU/2018/646"⟩, ⟨15, "DU/2009/1240"⟩, ⟨21, "DU/2018/646"⟩, ⟨96, "DU/2009/1240"⟩, ⟨122, "DU/2024/731"⟩, ⟨122, "DU/2001/1371"⟩, ⟨217, "DU/2018/646"⟩, ⟨412, "DU/2018/646"⟩, ⟨436, "DU/2023/2760"⟩, ⟨436, "DU/2024/879"⟩, ⟨436, "DU/1997/926"⟩, ⟨482, "DU/1997/602"⟩, ⟨574, "DU/1960/168"⟩, ⟨575, "DU/1960/168"⟩, ⟨597, "DU/2014/409"⟩, ⟨657, "DU/2023/1963"⟩, ⟨657, "DU/2001/1148"⟩, ⟨658, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/324"⟩, ⟨15, "DU/2024/236"⟩, ⟨15, "DU/2023/1270"⟩, ⟨122, "DU/2024/728"⟩, ⟨436, "DU/2023/2383"⟩, ⟨482, "DU/2023/1047"⟩, ⟨574, "DU/2024/572"⟩, ⟨657, "DU/2022/1124"⟩, ⟨658, "DU/2024/402"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1480

import PlLaw.Ext

/-! DU/2015/1925: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1925
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1048" => .uchylony
  | "DU/2022/2452" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1283" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/487" => .uchylony
  | "DU/2024/512" => .uchylony
  | "DU/2024/696" => .obowiazujacy
  | "DU/2024/725" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/696"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1925"⟩, ⟨1, "DU/2024/696"⟩, ⟨10, "DU/2004/593"⟩, ⟨11, "DU/2024/834"⟩, ⟨11, "DU/2024/1222"⟩, ⟨11, "DU/1994/414"⟩, ⟨14, "DU/2024/879"⟩, ⟨14, "DU/1997/939"⟩, ⟨15, "DU/2023/1688"⟩, ⟨15, "DU/1994/388"⟩, ⟨33, "DU/2004/593"⟩, ⟨34, "DU/2004/593"⟩, ⟨35, "DU/2024/878"⟩, ⟨35, "DU/2024/1222"⟩, ⟨35, "DU/1974/141"⟩, ⟨77, "DU/2024/858"⟩, ⟨77, "DU/2024/1222"⟩, ⟨77, "DU/2024/1237"⟩, ⟨77, "DU/2004/2135"⟩, ⟨77, "DU/1964/93"⟩, ⟨199, "DU/1997/939"⟩, ⟨199, "DU/2016/996"⟩, ⟨200, "DU/2024/879"⟩, ⟨200, "DU/2012/855"⟩, ⟨200, "DU/2016/996"⟩, ⟨217, "DU/2023/2760"⟩, ⟨217, "DU/2024/858"⟩, ⟨217, "DU/2024/859"⟩, ⟨217, "DU/2024/1222"⟩, ⟨217, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2452"⟩, ⟨10, "DU/2024/1283"⟩, ⟨11, "DU/2024/725"⟩, ⟨14, "DU/2023/2488"⟩, ⟨15, "DU/2021/1048"⟩, ⟨35, "DU/2023/1465"⟩, ⟨77, "DU/2024/146"⟩, ⟨77, "DU/2024/1061"⟩, ⟨199, "DU/2024/487"⟩, ⟨200, "DU/2024/512"⟩, ⟨217, "DU/2023/2505"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1925

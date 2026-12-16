import PlLaw.Ext

/-! DU/1996/32: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_32
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/440" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/181" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/1325" => .obowiazujacy
  | "DU/2009/594" => .obowiazujacy
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2023/1446" => .uchylony
  | "DU/2023/725" => .obowiazujacy
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1176" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1440" => .uchylony
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1649" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/386" => .uchylony
  | "DU/2024/558" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/858"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1996/32"⟩, ⟨1, "DU/2024/858"⟩, ⟨21, "DU/2023/725"⟩, ⟨21, "DU/2001/733"⟩, ⟨22, "DU/2024/1635"⟩, ⟨22, "DU/1995/654"⟩, ⟨25, "DU/1991/350"⟩, ⟨27, "DU/2024/1635"⟩, ⟨27, "DU/2018/1716"⟩, ⟨47, "DU/2001/27"⟩, ⟨111, "DU/2000/1310"⟩, ⟨111, "DU/2003/1325"⟩, ⟨111, "DU/2009/594"⟩, ⟨111, "DU/2015/1854"⟩, ⟨121, "DU/2000/1310"⟩, ⟨137, "DU/2018/2529"⟩, ⟨137, "DU/2024/858"⟩, ⟨137, "DU/2019/1622"⟩, ⟨139, "DU/2024/1635"⟩, ⟨139, "DU/1984/268"⟩, ⟨167, "DU/2001/733"⟩, ⟨192, "DU/2024/1222"⟩, ⟨192, "DU/1997/741"⟩, ⟨193, "DU/2001/27"⟩, ⟨200, "DU/1989/440"⟩, ⟨200, "DU/1992/85"⟩, ⟨200, "DU/1993/181"⟩, ⟨200, "DU/1996/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1446"⟩, ⟨22, "DU/2024/1440"⟩, ⟨25, "DU/2024/226"⟩, ⟨27, "DU/2024/386"⟩, ⟨47, "DU/2024/558"⟩, ⟨137, "DU/2024/1649"⟩, ⟨139, "DU/2024/1176"⟩, ⟨192, "DU/2024/1145"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_32

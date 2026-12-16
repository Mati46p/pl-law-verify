import PlLaw.Ext

/-! DU/2002/1178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1995/641" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2025" => .obowiazujacy
  | "DU/2022/309" => .uchylony
  | "DU/2023/1124" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/2488" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/850" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/850"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1178"⟩, ⟨1, "DU/2024/850"⟩, ⟨33, "DU/2018/646"⟩, ⟨36, "DU/2024/879"⟩, ⟨36, "DU/1997/939"⟩, ⟨66, "DU/1960/168"⟩, ⟨106, "DU/2018/646"⟩, ⟨113, "DU/2023/1285"⟩, ⟨113, "DU/2023/1723"⟩, ⟨113, "DU/2023/1843"⟩, ⟨113, "DU/2024/850"⟩, ⟨113, "DU/2018/723"⟩, ⟨178, "DU/1960/168"⟩, ⟨179, "DU/2018/646"⟩, ⟨200, "DU/2022/2025"⟩, ⟨200, "DU/1997/938"⟩, ⟨215, "DU/2018/646"⟩, ⟨280, "DU/1997/939"⟩, ⟨289, "DU/1996/496"⟩, ⟨289, "DU/1999/931"⟩, ⟨289, "DU/2000/1099"⟩, ⟨289, "DU/2002/676"⟩, ⟨290, "DU/1999/931"⟩, ⟨290, "DU/2000/1099"⟩, ⟨290, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/309"⟩, ⟨33, "DU/2024/236"⟩, ⟨36, "DU/2023/2488"⟩, ⟨66, "DU/2024/572"⟩, ⟨113, "DU/2023/1124"⟩, ⟨289, "DU/1994/703"⟩, ⟨289, "DU/1995/641"⟩, ⟨289, "DU/1997/449"⟩, ⟨289, "DU/1998/1063"⟩, ⟨290, "DU/1998/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1178

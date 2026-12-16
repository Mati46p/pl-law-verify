import PlLaw.Ext

/-! DU/1997/681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_681
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/681" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/2125" => .uchylony
  | "DU/2023/2465" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1513" => .obowiazujacy
  | "DU/2024/281" => .uchylony
  | "DU/2024/534" => .uchylony
  | "DU/2024/581" => .obowiazujacy
  | "DU/2024/686" => .uchylony
  | "DU/2024/799" => .uchylony
  | "DU/2024/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1229"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/681"⟩, ⟨1, "DU/2024/1229"⟩, ⟨22, "DU/2001/1381"⟩, ⟨35, "DU/2011/654"⟩, ⟨105, "DU/2024/878"⟩, ⟨105, "DU/2024/1222"⟩, ⟨105, "DU/1974/141"⟩, ⟨131, "DU/2024/1237"⟩, ⟨131, "DU/1964/93"⟩, ⟨137, "DU/2001/1381"⟩, ⟨142, "DU/2011/654"⟩, ⟨158, "DU/1960/168"⟩, ⟨202, "DU/2008/1570"⟩, ⟨202, "DU/2011/657"⟩, ⟨223, "DU/2011/657"⟩, ⟨225, "DU/2011/657"⟩, ⟨294, "DU/2011/657"⟩, ⟨298, "DU/2011/657"⟩, ⟨330, "DU/2022/2280"⟩, ⟨342, "DU/2010/618"⟩, ⟨399, "DU/2008/1570"⟩, ⟨400, "DU/2024/1513"⟩, ⟨400, "DU/2002/1204"⟩, ⟨445, "DU/2002/1204"⟩, ⟨460, "DU/2024/581"⟩, ⟨460, "DU/2009/417"⟩, ⟨479, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/281"⟩, ⟨22, "DU/2024/686"⟩, ⟨35, "DU/2024/799"⟩, ⟨105, "DU/2023/1465"⟩, ⟨131, "DU/2024/1061"⟩, ⟨202, "DU/2024/924"⟩, ⟨202, "DU/2023/2465"⟩, ⟨330, "DU/2023/2125"⟩, ⟨342, "DU/2024/534"⟩, ⟨469, "DU/1997/153"⟩, ⟨469, "DU/1997/468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_681

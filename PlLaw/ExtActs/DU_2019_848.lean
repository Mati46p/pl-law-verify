import PlLaw.Ext

/-! DU/2019/848: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_848
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/2393" => .obowiazujacy
  | "DU/2022/385" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/20" => .obowiazujacy
  | "DU/2023/511" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/82" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/511"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/848"⟩, ⟨1, "DU/2023/511"⟩, ⟨9, "DU/2023/1273"⟩, ⟨9, "DU/2009/1240"⟩, ⟨17, "DU/2003/873"⟩, ⟨19, "DU/2022/1722"⟩, ⟨19, "DU/1993/34"⟩, ⟨29, "DU/2023/951"⟩, ⟨29, "DU/2022/385"⟩, ⟨29, "DU/2022/2393"⟩, ⟨29, "DU/2003/1568"⟩, ⟨29, "DU/1983/173"⟩, ⟨29, "DU/1997/24"⟩, ⟨29, "DU/1997/539"⟩, ⟨57, "DU/2023/20"⟩, ⟨57, "DU/2002/1204"⟩, ⟨57, "DU/2011/1243"⟩, ⟨142, "DU/2023/803"⟩, ⟨142, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/82"⟩, ⟨9, "DU/2023/1270"⟩, ⟨17, "DU/2023/571"⟩, ⟨29, "DU/2022/840"⟩, ⟨29, "DU/2020/164"⟩, ⟨57, "DU/2020/344"⟩, ⟨142, "DU/2023/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_848

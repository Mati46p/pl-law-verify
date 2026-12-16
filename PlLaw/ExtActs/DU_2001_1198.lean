import PlLaw.Ext

/-! DU/2001/1198: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1198
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2157" => .obowiazujacy
  | "DU/2020/2176" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2022/329" => .uchylony
  | "DU/2022/396" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/1198"⟩, ⟨1, "DU/2021/1598"⟩, ⟨2, "DU/2021/1641"⟩, ⟨4, "DU/2021/1598"⟩, ⟨5, "DU/2021/1641"⟩, ⟨28, "DU/2020/568"⟩, ⟨28, "DU/2020/2157"⟩, ⟨28, "DU/2015/1240"⟩, ⟨35, "DU/2010/226"⟩, ⟨71, "DU/2000/1037"⟩, ⟨81, "DU/2021/1641"⟩, ⟨140, "DU/1960/168"⟩, ⟨153, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2176"⟩, ⟨28, "DU/2018/2232"⟩, ⟨28, "DU/2021/2445"⟩, ⟨35, "DU/2022/396"⟩, ⟨153, "DU/2022/329"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1198

import PlLaw.Ext

/-! DU/2020/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1843" => .uchylony
  | "DU/2020/694" => .obowiazujacy
  | "DU/2020/818" => .obowiazujacy
  | "DU/2021/1057" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/289" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/986" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/547" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1079"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2020/694"⟩, ⟨1, "DU/2022/1079"⟩, ⟨5, "DU/2020/818"⟩, ⟨5, "DU/2014/1146"⟩, ⟨8, "DU/2022/1079"⟩, ⟨8, "DU/2006/1658"⟩, ⟨19, "DU/2009/1240"⟩, ⟨28, "DU/2009/1240"⟩, ⟨49, "DU/2006/1658"⟩, ⟨50, "DU/2022/1260"⟩, ⟨50, "DU/2022/1261"⟩, ⟨50, "DU/2008/1227"⟩, ⟨64, "DU/2009/1240"⟩, ⟨65, "DU/2021/1491"⟩, ⟨65, "DU/2021/2052"⟩, ⟨65, "DU/2022/1301"⟩, ⟨65, "DU/1960/168"⟩, ⟨66, "DU/1960/168"⟩, ⟨69, "DU/1960/168"⟩, ⟨71, "DU/2009/1240"⟩, ⟨78, "DU/2022/583"⟩, ⟨78, "DU/1998/576"⟩, ⟨79, "DU/2006/1658"⟩, ⟨80, "DU/2009/1240"⟩, ⟨81, "DU/2009/1240"⟩, ⟨82, "DU/2009/1240"⟩, ⟨84, "DU/2006/1658"⟩, ⟨85, "DU/2005/114"⟩, ⟨87, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/986"⟩, ⟨8, "DU/2021/1057"⟩, ⟨19, "DU/2021/305"⟩, ⟨50, "DU/2022/1029"⟩, ⟨65, "DU/2021/735"⟩, ⟨78, "DU/2022/547"⟩, ⟨79, "DU/2019/1843"⟩, ⟨79, "DU/2004/177"⟩, ⟨85, "DU/2021/289"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_694

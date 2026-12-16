import PlLaw.Ext

/-! DU/2017/2303: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2303
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2020/1383" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1574" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/1633" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/402" => .uchylony
  | "DU/2021/746" => .uchylony
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/25" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1574"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/2303"⟩, ⟨1, "DU/2021/1574"⟩, ⟨5, "DU/2021/1192"⟩, ⟨5, "DU/2021/2333"⟩, ⟨5, "DU/2010/618"⟩, ⟨34, "DU/2010/618"⟩, ⟨43, "DU/2021/1598"⟩, ⟨43, "DU/2021/2054"⟩, ⟨43, "DU/2021/2269"⟩, ⟨43, "DU/2022/25"⟩, ⟨43, "DU/2019/2019"⟩, ⟨47, "DU/2009/1240"⟩, ⟨51, "DU/2019/2019"⟩, ⟨69, "DU/2006/1592"⟩, ⟨70, "DU/2019/2136"⟩, ⟨70, "DU/2000/306"⟩, ⟨76, "DU/2006/1592"⟩, ⟨104, "DU/1974/141"⟩, ⟨105, "DU/2010/618"⟩, ⟨108, "DU/2010/618"⟩, ⟨122, "DU/2021/2105"⟩, ⟨122, "DU/2022/24"⟩, ⟨122, "DU/2018/646"⟩, ⟨129, "DU/1994/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/402"⟩, ⟨5, "DU/2020/1383"⟩, ⟨43, "DU/2021/1129"⟩, ⟨47, "DU/2021/305"⟩, ⟨69, "DU/2021/1633"⟩, ⟨122, "DU/2021/162"⟩, ⟨129, "DU/2021/746"⟩, ⟨129, "DU/2021/2445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2303

import PlLaw.Ext

/-! DU/2026/1733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2023/1234"⟩, ⟨13, "DU/1991/350"⟩, ⟨13, "DU/2004/2135"⟩, ⟨13, "DU/2017/59"⟩, ⟨16, "DU/2011/1203"⟩, ⟨21, "DU/1994/36"⟩, ⟨22, "DU/1994/214"⟩, ⟨23, "DU/1994/214"⟩, ⟨25, "DU/1994/36"⟩, ⟨34, "DU/2022/655"⟩, ⟨41, "DU/2022/655"⟩, ⟨45, "DU/2022/655"⟩, ⟨63, "DU/2021/2490"⟩, ⟨83, "DU/2016/1579"⟩, ⟨86, "DU/1960/168"⟩, ⟨88, "DU/2022/655"⟩, ⟨91, "DU/2023/1234"⟩, ⟨114, "DU/1994/36"⟩, ⟨129, "DU/1960/168"⟩, ⟨153, "DU/2021/2490"⟩, ⟨159, "DU/2011/814"⟩, ⟨175, "DU/2004/2135"⟩, ⟨215, "DU/1992/254"⟩, ⟨215, "DU/2011/13"⟩, ⟨216, "DU/2023/1234"⟩, ⟨221, "DU/1991/350"⟩, ⟨222, "DU/1992/254"⟩, ⟨225, "DU/1996/56"⟩, ⟨226, "DU/2004/2135"⟩, ⟨227, "DU/2010/1427"⟩, ⟨228, "DU/2011/814"⟩, ⟨229, "DU/2017/59"⟩, ⟨232, "DU/2018/1668"⟩, ⟨233, "DU/2022/350"⟩, ⟨239, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1733

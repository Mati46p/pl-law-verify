import PlLaw.Ext

/-! DU/2023/1672: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1672
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2022/1730" => .obowiazujacy
  | "DU/2022/2306" => .obowiazujacy
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨22, "DU/1997/934"⟩, ⟨28, "DU/1998/887"⟩, ⟨33, "DU/1998/1118"⟩, ⟨34, "DU/1982/19"⟩, ⟨35, "DU/1982/19"⟩, ⟨36, "DU/1999/999"⟩, ⟨44, "DU/2000/1158"⟩, ⟨45, "DU/2009/800"⟩, ⟨46, "DU/2010/618"⟩, ⟨87, "DU/2011/814"⟩, ⟨90, "DU/2017/59"⟩, ⟨100, "DU/2018/5"⟩, ⟨101, "DU/2018/1669"⟩, ⟨107, "DU/2018/1668"⟩, ⟨149, "DU/2019/534"⟩, ⟨161, "DU/2022/583"⟩, ⟨162, "DU/2022/1730"⟩, ⟨167, "DU/2022/2306"⟩, ⟨168, "DU/2022/2463"⟩, ⟨195, "DU/2017/2203"⟩, ⟨241, "DU/2009/1240"⟩, ⟨242, "DU/1994/591"⟩, ⟨248, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨188, "DU/2022/2666"⟩, ⟨193, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1672

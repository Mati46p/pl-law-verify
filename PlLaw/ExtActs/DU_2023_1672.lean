import PlLaw.Ext

/-! DU/2023/1672: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1672
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨12, "DU/1998/1118"⟩, ⟨22, "DU/1997/934"⟩, ⟨28, "DU/1998/887"⟩, ⟨29, "DU/1982/19"⟩, ⟨33, "DU/1998/1118"⟩, ⟨34, "DU/1982/19"⟩, ⟨35, "DU/1982/19"⟩, ⟨36, "DU/1999/999"⟩, ⟨42, "DU/2017/1530"⟩, ⟨44, "DU/2000/1158"⟩, ⟨45, "DU/2009/800"⟩, ⟨45, "DU/2017/59"⟩, ⟨46, "DU/2010/618"⟩, ⟨89, "DU/2011/814"⟩, ⟨92, "DU/2017/59"⟩, ⟨102, "DU/2018/5"⟩, ⟨103, "DU/2018/1669"⟩, ⟨109, "DU/2018/1668"⟩, ⟨123, "DU/1998/1118"⟩, ⟨125, "DU/2002/1679"⟩, ⟨144, "DU/2019/534"⟩, ⟨151, "DU/2019/534"⟩, ⟨164, "DU/2022/583"⟩, ⟨164, "DU/2017/2203"⟩, ⟨165, "DU/2022/1730"⟩, ⟨170, "DU/2022/2306"⟩, ⟨170, "DU/2018/1668"⟩, ⟨171, "DU/2022/2463"⟩, ⟨172, "DU/2009/1240"⟩, ⟨189, "DU/1960/168"⟩, ⟨193, "DU/2019/534"⟩, ⟨198, "DU/2017/2203"⟩, ⟨245, "DU/2009/1240"⟩, ⟨246, "DU/1994/591"⟩, ⟨259, "DU/1997/934"⟩, ⟨259, "DU/1999/999"⟩, ⟨259, "DU/2011/814"⟩, ⟨259, "DU/2018/1668"⟩, ⟨259, "DU/2022/1730"⟩, ⟨259, "DU/2022/2463"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨191, "DU/2022/2666"⟩, ⟨196, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1672

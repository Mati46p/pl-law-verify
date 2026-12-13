import PlLaw.Ext

/-! DU/2021/1093: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1093
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1088" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/2290" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1210" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/412" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/2166" => .uchylony
  | "DU/2020/247" => .uchylony
  | "DU/2020/411" => .uchylony
  | "DU/2020/722" => .uchylony
  | "DU/2021/110" => .uchylony
  | "DU/2021/133" => .uchylony
  | "DU/2021/144" => .uchylony
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/610" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/716" => .uchylony
  | "DU/2021/784" => .obowiazujacy
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/868"⟩, ⟨0, "DU/1997/348"⟩, ⟨163, "DU/2001/636"⟩, ⟨164, "DU/2021/694"⟩, ⟨164, "DU/2006/1200"⟩, ⟨165, "DU/2021/255"⟩, ⟨165, "DU/2007/343"⟩, ⟨170, "DU/2009/11"⟩, ⟨175, "DU/2014/1088"⟩, ⟨175, "DU/2017/2290"⟩, ⟨176, "DU/2015/478"⟩, ⟨209, "DU/2020/1565"⟩, ⟨209, "DU/2021/234"⟩, ⟨209, "DU/2018/9"⟩, ⟨238, "DU/2018/317"⟩, ⟨243, "DU/2019/42"⟩, ⟨270, "DU/2018/2538"⟩, ⟨270, "DU/2019/412"⟩, ⟨270, "DU/2019/1210"⟩, ⟨270, "DU/2019/1495"⟩, ⟨270, "DU/2019/1532"⟩, ⟨271, "DU/2019/1524"⟩, ⟨274, "DU/2021/234"⟩, ⟨274, "DU/2021/784"⟩, ⟨338, "DU/2019/1524"⟩, ⟨341, "DU/2019/1524"⟩, ⟨346, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/716"⟩, ⟨163, "DU/2020/2166"⟩, ⟨164, "DU/2021/133"⟩, ⟨165, "DU/2020/411"⟩, ⟨170, "DU/2020/722"⟩, ⟨176, "DU/2021/610"⟩, ⟨209, "DU/2020/247"⟩, ⟨238, "DU/2021/110"⟩, ⟨243, "DU/2021/144"⟩, ⟨346, "DU/2021/305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1093

import PlLaw.Ext

/-! DU/2018/2538: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2538
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨1, "DU/2007/905"⟩, ⟨2, "DU/2009/1070"⟩, ⟨13, "DU/2015/1223"⟩, ⟨21, "DU/1997/348"⟩, ⟨22, "DU/1997/348"⟩, ⟨34, "DU/2018/646"⟩, ⟨35, "DU/2011/654"⟩, ⟨36, "DU/2009/1240"⟩, ⟨60, "DU/2000/1099"⟩, ⟨61, "DU/2019/1532"⟩, ⟨68, "DU/2004/535"⟩, ⟨70, "DU/2000/1099"⟩, ⟨70, "DU/2005/1538"⟩, ⟨70, "DU/2007/905"⟩, ⟨88, "DU/1997/348"⟩, ⟨92, "DU/2000/1099"⟩, ⟨100, "DU/2015/478"⟩, ⟨100, "DU/2016/831"⟩, ⟨104, "DU/2001/627"⟩, ⟨108, "DU/2000/1099"⟩, ⟨114, "DU/1994/591"⟩, ⟨114, "DU/2017/1089"⟩, ⟨153, "DU/1997/553"⟩, ⟨164, "DU/1997/348"⟩, ⟨175, "DU/2004/535"⟩, ⟨189, "DU/1960/168"⟩, ⟨199, "DU/2015/1223"⟩, ⟨200, "DU/1997/348"⟩, ⟨202, "DU/2022/2243"⟩, ⟨203, "DU/2022/2687"⟩, ⟨204, "DU/2022/2687"⟩, ⟨205, "DU/2020/568"⟩, ⟨207, "DU/2009/1240"⟩, ⟨214, "DU/1997/348"⟩, ⟨216, "DU/2022/2243"⟩, ⟨217, "DU/2022/2687"⟩, ⟨218, "DU/2022/2687"⟩, ⟨219, "DU/2022/2243"⟩, ⟨222, "DU/2022/2687"⟩, ⟨229, "DU/1992/86"⟩, ⟨230, "DU/2022/2243"⟩, ⟨230, "DU/2022/202"⟩, ⟨237, "DU/1997/348"⟩, ⟨239, "DU/2022/2243"⟩, ⟨240, "DU/2022/2243"⟩, ⟨241, "DU/2022/2687"⟩, ⟨242, "DU/2022/2687"⟩, ⟨245, "DU/1997/348"⟩, ⟨247, "DU/2020/568"⟩, ⟨247, "DU/2022/2243"⟩, ⟨248, "DU/2020/568"⟩, ⟨248, "DU/2022/2243"⟩, ⟨249, "DU/2020/568"⟩, ⟨249, "DU/2022/2687"⟩, ⟨250, "DU/2020/568"⟩, ⟨250, "DU/2022/2687"⟩, ⟨251, "DU/2020/568"⟩, ⟨251, "DU/2022/2243"⟩, ⟨252, "DU/2020/568"⟩, ⟨252, "DU/2022/2687"⟩, ⟨253, "DU/2020/568"⟩, ⟨253, "DU/2022/2687"⟩, ⟨254, "DU/2020/568"⟩, ⟨254, "DU/2022/2687"⟩, ⟨255, "DU/2020/568"⟩, ⟨255, "DU/2022/2243"⟩, ⟨256, "DU/2020/568"⟩, ⟨256, "DU/2022/2243"⟩, ⟨257, "DU/2020/568"⟩, ⟨257, "DU/2022/2243"⟩, ⟨258, "DU/2020/568"⟩, ⟨258, "DU/2022/2687"⟩, ⟨260, "DU/2022/2243"⟩, ⟨261, "DU/2022/2687"⟩, ⟨263, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2538

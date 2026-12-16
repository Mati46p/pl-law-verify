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
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨1, "DU/2007/905"⟩, ⟨2, "DU/2009/1070"⟩, ⟨12, "DU/2015/1223"⟩, ⟨15, "DU/2015/1223"⟩, ⟨23, "DU/1997/348"⟩, ⟨24, "DU/1997/348"⟩, ⟨37, "DU/2018/646"⟩, ⟨38, "DU/2011/654"⟩, ⟨39, "DU/2009/1240"⟩, ⟨61, "DU/2000/1099"⟩, ⟨62, "DU/2019/1532"⟩, ⟨69, "DU/2004/535"⟩, ⟨71, "DU/2000/1099"⟩, ⟨71, "DU/2005/1538"⟩, ⟨71, "DU/2007/905"⟩, ⟨89, "DU/1997/348"⟩, ⟨93, "DU/2000/1099"⟩, ⟨102, "DU/2015/478"⟩, ⟨102, "DU/2016/831"⟩, ⟨105, "DU/2001/627"⟩, ⟨108, "DU/2000/1099"⟩, ⟨112, "DU/1994/591"⟩, ⟨112, "DU/2017/1089"⟩, ⟨150, "DU/1997/553"⟩, ⟨161, "DU/1997/348"⟩, ⟨172, "DU/2004/535"⟩, ⟨186, "DU/1960/168"⟩, ⟨196, "DU/2015/1223"⟩, ⟨197, "DU/1997/348"⟩, ⟨199, "DU/2022/2243"⟩, ⟨200, "DU/2022/2687"⟩, ⟨201, "DU/2022/2687"⟩, ⟨202, "DU/2020/568"⟩, ⟨204, "DU/2009/1240"⟩, ⟨211, "DU/1997/348"⟩, ⟨213, "DU/2022/2243"⟩, ⟨214, "DU/2022/2687"⟩, ⟨215, "DU/2022/2687"⟩, ⟨216, "DU/2022/2243"⟩, ⟨220, "DU/2022/2687"⟩, ⟨227, "DU/1992/86"⟩, ⟨228, "DU/2022/2243"⟩, ⟨228, "DU/2022/202"⟩, ⟨235, "DU/1997/348"⟩, ⟨237, "DU/2022/2243"⟩, ⟨238, "DU/2022/2243"⟩, ⟨239, "DU/2022/2687"⟩, ⟨240, "DU/2022/2687"⟩, ⟨243, "DU/1997/348"⟩, ⟨245, "DU/2020/568"⟩, ⟨245, "DU/2022/2243"⟩, ⟨246, "DU/2020/568"⟩, ⟨247, "DU/2020/568"⟩, ⟨247, "DU/2022/2687"⟩, ⟨248, "DU/2020/568"⟩, ⟨248, "DU/2022/2687"⟩, ⟨249, "DU/2020/568"⟩, ⟨249, "DU/2022/2243"⟩, ⟨250, "DU/2020/568"⟩, ⟨250, "DU/2022/2687"⟩, ⟨251, "DU/2020/568"⟩, ⟨251, "DU/2022/2687"⟩, ⟨252, "DU/2020/568"⟩, ⟨252, "DU/2022/2687"⟩, ⟨253, "DU/2020/568"⟩, ⟨253, "DU/2022/2243"⟩, ⟨254, "DU/2020/568"⟩, ⟨254, "DU/2022/2243"⟩, ⟨255, "DU/2020/568"⟩, ⟨255, "DU/2022/2243"⟩, ⟨256, "DU/2020/568"⟩, ⟨256, "DU/2022/2687"⟩, ⟨257, "DU/2020/568"⟩, ⟨258, "DU/2022/2243"⟩, ⟨259, "DU/2022/2687"⟩, ⟨261, "DU/2009/1240"⟩, ⟨287, "DU/2018/2538"⟩, ⟨292, "DU/2018/646"⟩, ⟨293, "DU/2011/654"⟩, ⟨294, "DU/2009/1240"⟩, ⟨296, "DU/2018/2538"⟩, ⟨301, "DU/2007/905"⟩, ⟨301, "DU/2015/1223"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2538

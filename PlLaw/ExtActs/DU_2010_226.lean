import PlLaw.Ext

/-! DU/2010/226: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_226
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2536" => .uchylony
  | "DU/2022/2554" => .uchylony
  | "DU/2022/396" => .uchylony
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1784" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/646" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/291" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/825"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2010/226"⟩, ⟨1, "DU/2023/825"⟩, ⟨12, "DU/1997/939"⟩, ⟨18, "DU/2023/825"⟩, ⟨18, "DU/2023/1723"⟩, ⟨18, "DU/2005/1538"⟩, ⟨30, "DU/2024/18"⟩, ⟨30, "DU/2024/96"⟩, ⟨30, "DU/2000/1037"⟩, ⟨41, "DU/2005/1538"⟩, ⟨47, "DU/1997/939"⟩, ⟨50, "DU/2000/1037"⟩, ⟨53, "DU/1997/939"⟩, ⟨54, "DU/2005/1538"⟩, ⟨57, "DU/2023/825"⟩, ⟨57, "DU/2023/1705"⟩, ⟨57, "DU/2023/1784"⟩, ⟨57, "DU/2023/1843"⟩, ⟨57, "DU/2016/996"⟩, ⟨89, "DU/2000/1037"⟩, ⟨103, "DU/2000/1037"⟩, ⟨107, "DU/2023/825"⟩, ⟨107, "DU/2023/1723"⟩, ⟨107, "DU/1997/939"⟩, ⟨107, "DU/2005/1538"⟩, ⟨111, "DU/1997/939"⟩, ⟨114, "DU/2000/1037"⟩, ⟨116, "DU/2016/2259"⟩, ⟨122, "DU/2000/1037"⟩, ⟨136, "DU/2024/291"⟩, ⟨136, "DU/1997/484"⟩, ⟨140, "DU/2016/996"⟩, ⟨146, "DU/2016/996"⟩, ⟨150, "DU/2016/996"⟩, ⟨151, "DU/2023/803"⟩, ⟨151, "DU/1960/168"⟩, ⟨153, "DU/2005/1539"⟩, ⟨160, "DU/2016/996"⟩, ⟨176, "DU/1997/939"⟩, ⟨177, "DU/2016/2259"⟩, ⟨189, "DU/2000/1037"⟩, ⟨190, "DU/2016/996"⟩, ⟨190, "DU/2005/1538"⟩, ⟨190, "DU/2000/1037"⟩, ⟨197, "DU/2023/1723"⟩, ⟨197, "DU/2015/1513"⟩, ⟨198, "DU/2023/1705"⟩, ⟨198, "DU/2023/1860"⟩, ⟨198, "DU/2002/1270"⟩, ⟨200, "DU/2016/996"⟩, ⟨201, "DU/1960/168"⟩, ⟨204, "DU/2016/996"⟩, ⟨210, "DU/2005/1538"⟩, ⟨211, "DU/2005/1538"⟩, ⟨219, "DU/2016/996"⟩, ⟨220, "DU/2016/996"⟩, ⟨228, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/396"⟩, ⟨12, "DU/2023/2488"⟩, ⟨18, "DU/2023/646"⟩, ⟨18, "DU/2023/1941"⟩, ⟨57, "DU/2022/2253"⟩, ⟨107, "DU/2022/2554"⟩, ⟨116, "DU/2024/125"⟩, ⟨151, "DU/2023/775"⟩, ⟨197, "DU/2022/2536"⟩, ⟨198, "DU/2023/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_226

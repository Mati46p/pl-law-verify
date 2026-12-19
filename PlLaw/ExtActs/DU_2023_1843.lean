import PlLaw.Ext

/-! DU/2023/1843: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1843
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1964/59"⟩, ⟨3, "DU/1992/86"⟩, ⟨3, "DU/2004/1205"⟩, ⟨3, "DU/2012/855"⟩, ⟨3, "DU/2015/1844"⟩, ⟨3, "DU/2017/1089"⟩, ⟨3, "DU/2021/1177"⟩, ⟨3, "DU/2022/872"⟩, ⟨7, "DU/2004/1205"⟩, ⟨14, "DU/2003/535"⟩, ⟨14, "DU/2015/978"⟩, ⟨26, "DU/2015/1844"⟩, ⟨40, "DU/2004/1546"⟩, ⟨41, "DU/2004/1546"⟩, ⟨42, "DU/2004/1546"⟩, ⟨49, "DU/2005/1538"⟩, ⟨50, "DU/2005/1538"⟩, ⟨56, "DU/1997/939"⟩, ⟨91, "DU/2004/1546"⟩, ⟨121, "DU/2004/1205"⟩, ⟨145, "DU/2003/535"⟩, ⟨151, "DU/2004/1205"⟩, ⟨152, "DU/2016/996"⟩, ⟨153, "DU/2016/996"⟩, ⟨195, "DU/2017/2486"⟩, ⟨195, "DU/2005/1538"⟩, ⟨207, "DU/1964/59"⟩, ⟨208, "DU/1983/207"⟩, ⟨208, "DU/2023/1843"⟩, ⟨209, "DU/1991/350"⟩, ⟨223, "DU/1992/86"⟩, ⟨227, "DU/2012/855"⟩, ⟨228, "DU/1997/939"⟩, ⟨229, "DU/2003/535"⟩, ⟨231, "DU/1982/147"⟩, ⟨232, "DU/2003/1153"⟩, ⟨233, "DU/2004/1205"⟩, ⟨240, "DU/2006/1119"⟩, ⟨243, "DU/2018/646"⟩, ⟨270, "DU/1994/591"⟩, ⟨279, "DU/2012/855"⟩, ⟨286, "DU/2021/1177"⟩, ⟨307, "DU/1982/210"⟩, ⟨317, "DU/2016/996"⟩, ⟨333, "DU/2015/1348"⟩, ⟨338, "DU/2015/1844"⟩, ⟨347, "DU/2016/996"⟩, ⟨353, "DU/2023/1843"⟩, ⟨355, "DU/2017/1089"⟩, ⟨356, "DU/2018/723"⟩, ⟨357, "DU/2021/1177"⟩, ⟨402, "DU/2021/1598"⟩, ⟨403, "DU/2022/872"⟩, ⟨404, "DU/2023/825"⟩, ⟨407, "DU/2017/2486"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1843

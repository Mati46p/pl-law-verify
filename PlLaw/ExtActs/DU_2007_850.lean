import PlLaw.Ext

/-! DU/2007/850: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_850
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/1228" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/242" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1135" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1588" => .uchylony
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1909" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/457" => .uchylony
  | "DU/2021/534" => .uchylony
  | "DU/2021/66" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/569" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/850"⟩, ⟨1, "DU/2020/2320"⟩, ⟨1, "DU/2021/1135"⟩, ⟨2, "DU/2021/1080"⟩, ⟨4, "DU/2020/2320"⟩, ⟨4, "DU/2021/1135"⟩, ⟨5, "DU/2021/1080"⟩, ⟨10, "DU/2021/2140"⟩, ⟨10, "DU/2022/655"⟩, ⟨10, "DU/2003/535"⟩, ⟨10, "DU/2015/978"⟩, ⟨11, "DU/1964/296"⟩, ⟨26, "DU/2019/55"⟩, ⟨50, "DU/2021/1491"⟩, ⟨50, "DU/2021/2052"⟩, ⟨50, "DU/1960/168"⟩, ⟨80, "DU/2019/55"⟩, ⟨104, "DU/2021/2105"⟩, ⟨104, "DU/2022/24"⟩, ⟨104, "DU/2018/646"⟩, ⟨106, "DU/2003/535"⟩, ⟨110, "DU/2003/535"⟩, ⟨122, "DU/2020/2320"⟩, ⟨133, "DU/2003/535"⟩, ⟨136, "DU/2020/2320"⟩, ⟨155, "DU/2021/1023"⟩, ⟨155, "DU/2021/2447"⟩, ⟨155, "DU/2022/655"⟩, ⟨155, "DU/1997/555"⟩, ⟨157, "DU/1997/555"⟩, ⟨169, "DU/2021/1080"⟩, ⟨169, "DU/2021/1236"⟩, ⟨169, "DU/2022/655"⟩, ⟨169, "DU/2021/2052"⟩, ⟨169, "DU/2001/1070"⟩, ⟨169, "DU/2016/177"⟩, ⟨183, "DU/2003/535"⟩, ⟨188, "DU/2021/1005"⟩, ⟨188, "DU/2021/1595"⟩, ⟨188, "DU/2021/2328"⟩, ⟨188, "DU/2022/655"⟩, ⟨188, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/242"⟩, ⟨10, "DU/2020/1228"⟩, ⟨10, "DU/2021/1588"⟩, ⟨11, "DU/2021/1805"⟩, ⟨26, "DU/2021/1909"⟩, ⟨50, "DU/2021/735"⟩, ⟨104, "DU/2021/162"⟩, ⟨122, "DU/2022/569"⟩, ⟨155, "DU/2021/534"⟩, ⟨169, "DU/2020/2072"⟩, ⟨169, "DU/2021/66"⟩, ⟨188, "DU/2021/457"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_850

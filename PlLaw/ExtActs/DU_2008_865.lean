import PlLaw.Ext

/-! DU/2008/865: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_865
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1301" => .uchylony
  | "DU/2021/1326" => .uchylony
  | "DU/2021/1941" => .uchylony
  | "DU/2021/1972" => .uchylony
  | "DU/2021/1973" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/2233" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1816" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/699" => .uchylony
  | "DU/2022/916" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1261"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/865"⟩, ⟨1, "DU/2022/1261"⟩, ⟨9, "DU/2022/1261"⟩, ⟨9, "DU/2022/1504"⟩, ⟨9, "DU/2011/981"⟩, ⟨10, "DU/2022/1250"⟩, ⟨10, "DU/2022/1726"⟩, ⟨10, "DU/2013/21"⟩, ⟨11, "DU/2022/974"⟩, ⟨11, "DU/2001/18"⟩, ⟨16, "DU/2011/981"⟩, ⟨17, "DU/2011/981"⟩, ⟨25, "DU/2011/981"⟩, ⟨26, "DU/2001/627"⟩, ⟨36, "DU/2022/1260"⟩, ⟨36, "DU/2022/1261"⟩, ⟨36, "DU/2022/1783"⟩, ⟨36, "DU/2022/1846"⟩, ⟨36, "DU/2008/1227"⟩, ⟨37, "DU/2011/981"⟩, ⟨41, "DU/2001/627"⟩, ⟨42, "DU/2001/627"⟩, ⟨43, "DU/2001/627"⟩, ⟨44, "DU/2001/627"⟩, ⟨48, "DU/2022/1846"⟩, ⟨48, "DU/1989/163"⟩, ⟨51, "DU/2001/627"⟩, ⟨57, "DU/2022/1816"⟩, ⟨57, "DU/2011/322"⟩, ⟨156, "DU/1960/168"⟩, ⟨162, "DU/2011/981"⟩, ⟨164, "DU/2011/981"⟩, ⟨165, "DU/2011/981"⟩, ⟨195, "DU/2001/627"⟩, ⟨196, "DU/2008/1227"⟩, ⟨197, "DU/2008/1227"⟩, ⟨199, "DU/2008/1227"⟩, ⟨219, "DU/1960/168"⟩, ⟨222, "DU/1960/168"⟩, ⟨225, "DU/2008/1227"⟩, ⟨249, "DU/2008/1227"⟩, ⟨250, "DU/2008/1227"⟩, ⟨258, "DU/2013/21"⟩, ⟨260, "DU/2013/21"⟩, ⟨264, "DU/2001/627"⟩, ⟨279, "DU/2013/21"⟩, ⟨289, "DU/2021/2163"⟩, ⟨289, "DU/1995/78"⟩, ⟨290, "DU/2001/627"⟩, ⟨291, "DU/2017/1566"⟩, ⟨292, "DU/2022/1726"⟩, ⟨292, "DU/2004/880"⟩, ⟨293, "DU/2005/1399"⟩, ⟨297, "DU/2001/627"⟩, ⟨314, "DU/2011/981"⟩, ⟨394, "DU/2001/627"⟩, ⟨396, "DU/2001/627"⟩, ⟨406, "DU/2001/627"⟩, ⟨407, "DU/2001/627"⟩, ⟨411, "DU/2008/1227"⟩, ⟨425, "DU/2011/981"⟩, ⟨426, "DU/2011/981"⟩, ⟨427, "DU/2011/981"⟩, ⟨428, "DU/2011/981"⟩, ⟨435, "DU/2008/1227"⟩, ⟨444, "DU/1960/168"⟩, ⟨505, "DU/2001/627"⟩, ⟨510, "DU/2001/1085"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1972"⟩, ⟨9, "DU/2022/1072"⟩, ⟨10, "DU/2022/699"⟩, ⟨11, "DU/2021/1941"⟩, ⟨18, "DU/2001/628"⟩, ⟨26, "DU/2021/1973"⟩, ⟨36, "DU/2022/1029"⟩, ⟨48, "DU/2021/1990"⟩, ⟨160, "DU/2001/628"⟩, ⟨186, "DU/2001/628"⟩, ⟨273, "DU/2001/628"⟩, ⟨289, "DU/2021/1326"⟩, ⟨291, "DU/2021/2233"⟩, ⟨292, "DU/2022/916"⟩, ⟨293, "DU/2021/1301"⟩, ⟨426, "DU/2001/628"⟩, ⟨486, "DU/2001/628"⟩, ⟨496, "DU/2001/628"⟩, ⟨509, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_865

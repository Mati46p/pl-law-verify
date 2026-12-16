import PlLaw.Ext

/-! DU/2003/592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/53" => .uchylony
  | "DU/1990/310" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/317" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1991/464"⟩, ⟨12, "DU/1991/464"⟩, ⟨21, "DU/2017/1529"⟩, ⟨23, "DU/1964/93"⟩, ⟨24, "DU/1964/93"⟩, ⟨39, "DU/1997/348"⟩, ⟨40, "DU/1997/348"⟩, ⟨40, "DU/2010/404"⟩, ⟨43, "DU/2018/1089"⟩, ⟨44, "DU/2018/1089"⟩, ⟨47, "DU/2021/234"⟩, ⟨48, "DU/2011/789"⟩, ⟨49, "DU/2011/789"⟩, ⟨52, "DU/1964/93"⟩, ⟨54, "DU/1991/24"⟩, ⟨55, "DU/1995/78"⟩, ⟨56, "DU/1997/741"⟩, ⟨57, "DU/2011/981"⟩, ⟨61, "DU/2011/981"⟩, ⟨62, "DU/2021/234"⟩, ⟨63, "DU/2000/1037"⟩, ⟨77, "DU/2015/349"⟩, ⟨80, "DU/2015/349"⟩, ⟨89, "DU/1997/741"⟩, ⟨113, "DU/2012/1529"⟩, ⟨124, "DU/1960/168"⟩, ⟨153, "DU/1960/168"⟩, ⟨163, "DU/1991/24"⟩, ⟨167, "DU/2015/349"⟩, ⟨171, "DU/2010/404"⟩, ⟨172, "DU/1964/93"⟩, ⟨173, "DU/2018/1089"⟩, ⟨174, "DU/2011/789"⟩, ⟨180, "DU/2011/981"⟩, ⟨198, "DU/1964/93"⟩, ⟨204, "DU/2010/404"⟩, ⟨206, "DU/2018/1089"⟩, ⟨208, "DU/1982/210"⟩, ⟨211, "DU/2011/789"⟩, ⟨213, "DU/1991/464"⟩, ⟨220, "DU/2012/1529"⟩, ⟨224, "DU/2000/1037"⟩, ⟨227, "DU/2005/1538"⟩, ⟨232, "DU/2011/789"⟩, ⟨233, "DU/2011/789"⟩, ⟨235, "DU/1993/211"⟩, ⟨237, "DU/1964/93"⟩, ⟨247, "DU/2000/1037"⟩, ⟨252, "DU/1964/93"⟩, ⟨257, "DU/2005/1539"⟩, ⟨261, "DU/1964/93"⟩, ⟨270, "DU/2000/1037"⟩, ⟨278, "DU/1991/464"⟩, ⟨283, "DU/2010/404"⟩, ⟨284, "DU/2018/1089"⟩, ⟨287, "DU/2011/789"⟩, ⟨291, "DU/1991/24"⟩, ⟨293, "DU/1964/93"⟩, ⟨301, "DU/2000/1037"⟩, ⟨305, "DU/2000/1037"⟩, ⟨317, "DU/1964/93"⟩, ⟨340, "DU/2025/620"⟩, ⟨341, "DU/1990/310"⟩, ⟨428, "DU/2026/317"⟩, ⟨430, "DU/2023/1688"⟩, ⟨435, "DU/2017/624"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1989/53"⟩, ⟨19, "DU/2018/1496"⟩, ⟨20, "DU/2018/1496"⟩, ⟨407, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_592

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
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1991/464"⟩, ⟨12, "DU/1991/464"⟩, ⟨16, "DU/2017/1529"⟩, ⟨18, "DU/1964/93"⟩, ⟨19, "DU/1964/93"⟩, ⟨35, "DU/1997/348"⟩, ⟨36, "DU/1997/348"⟩, ⟨37, "DU/2010/404"⟩, ⟨40, "DU/2018/1089"⟩, ⟨41, "DU/2018/1089"⟩, ⟨44, "DU/2021/234"⟩, ⟨45, "DU/2011/789"⟩, ⟨46, "DU/2011/789"⟩, ⟨49, "DU/1964/93"⟩, ⟨51, "DU/1991/24"⟩, ⟨52, "DU/1995/78"⟩, ⟨53, "DU/1997/741"⟩, ⟨54, "DU/2011/981"⟩, ⟨58, "DU/2011/981"⟩, ⟨59, "DU/2021/234"⟩, ⟨60, "DU/2000/1037"⟩, ⟨74, "DU/2015/349"⟩, ⟨77, "DU/2015/349"⟩, ⟨86, "DU/1997/741"⟩, ⟨110, "DU/2012/1529"⟩, ⟨121, "DU/1960/168"⟩, ⟨123, "DU/1960/168"⟩, ⟨150, "DU/1960/168"⟩, ⟨160, "DU/1991/24"⟩, ⟨164, "DU/2015/349"⟩, ⟨168, "DU/2010/404"⟩, ⟨169, "DU/1964/93"⟩, ⟨170, "DU/2018/1089"⟩, ⟨171, "DU/2011/789"⟩, ⟨177, "DU/2011/981"⟩, ⟨196, "DU/1964/93"⟩, ⟨204, "DU/2010/404"⟩, ⟨206, "DU/2018/1089"⟩, ⟨208, "DU/1982/210"⟩, ⟨211, "DU/2011/789"⟩, ⟨213, "DU/1991/464"⟩, ⟨220, "DU/2012/1529"⟩, ⟨224, "DU/2000/1037"⟩, ⟨225, "DU/2000/1037"⟩, ⟨227, "DU/2005/1538"⟩, ⟨232, "DU/2011/789"⟩, ⟨233, "DU/2011/789"⟩, ⟨235, "DU/1993/211"⟩, ⟨237, "DU/1964/93"⟩, ⟨247, "DU/2000/1037"⟩, ⟨252, "DU/1964/93"⟩, ⟨257, "DU/2005/1539"⟩, ⟨261, "DU/1964/93"⟩, ⟨270, "DU/2000/1037"⟩, ⟨277, "DU/1991/464"⟩, ⟨282, "DU/2010/404"⟩, ⟨283, "DU/2018/1089"⟩, ⟨286, "DU/2011/789"⟩, ⟨290, "DU/1991/24"⟩, ⟨292, "DU/1964/93"⟩, ⟨300, "DU/2000/1037"⟩, ⟨301, "DU/2000/1037"⟩, ⟨303, "DU/2000/1037"⟩, ⟨304, "DU/2000/1037"⟩, ⟨313, "DU/1964/93"⟩, ⟨337, "DU/2025/620"⟩, ⟨338, "DU/1990/310"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1989/53"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_592

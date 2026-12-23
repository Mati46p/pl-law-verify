import PlLaw.Ext

/-! DU/2011/789: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_789
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2001/18"⟩, ⟨9, "DU/1997/348"⟩, ⟨10, "DU/1997/348"⟩, ⟨16, "DU/2001/18"⟩, ⟨17, "DU/2008/1227"⟩, ⟨20, "DU/2001/18"⟩, ⟨59, "DU/1960/168"⟩, ⟨60, "DU/1960/168"⟩, ⟨67, "DU/2000/1037"⟩, ⟨69, "DU/2000/1037"⟩, ⟨71, "DU/2000/1037"⟩, ⟨73, "DU/2000/1037"⟩, ⟨99, "DU/2005/1399"⟩, ⟨100, "DU/1991/131"⟩, ⟨101, "DU/1991/131"⟩, ⟨103, "DU/1989/163"⟩, ⟨103, "DU/2003/717"⟩, ⟨104, "DU/1991/131"⟩, ⟨106, "DU/1995/78"⟩, ⟨106, "DU/2017/1566"⟩, ⟨107, "DU/1991/351"⟩, ⟨107, "DU/2001/627"⟩, ⟨108, "DU/1991/444"⟩, ⟨109, "DU/2003/1568"⟩, ⟨110, "DU/1985/60"⟩, ⟨111, "DU/2003/789"⟩, ⟨113, "DU/2002/1112"⟩, ⟨114, "DU/1997/44"⟩, ⟨115, "DU/2004/880"⟩, ⟨118, "DU/1985/49"⟩, ⟨129, "DU/2001/18"⟩, ⟨130, "DU/2001/18"⟩, ⟨136, "DU/2001/18"⟩, ⟨138, "DU/2001/18"⟩, ⟨139, "DU/2001/18"⟩, ⟨143, "DU/2001/18"⟩, ⟨144, "DU/2001/18"⟩, ⟨145, "DU/2001/18"⟩, ⟨148, "DU/2001/18"⟩, ⟨152, "DU/2001/18"⟩, ⟨153, "DU/2001/18"⟩, ⟨167, "DU/2003/717"⟩, ⟨195, "DU/1960/168"⟩, ⟨199, "DU/2003/717"⟩, ⟨200, "DU/2015/1777"⟩, ⟨207, "DU/1994/627"⟩, ⟨208, "DU/2003/721"⟩, ⟨209, "DU/2003/789"⟩, ⟨210, "DU/2009/340"⟩, ⟨211, "DU/2010/675"⟩, ⟨226, "DU/2008/1227"⟩, ⟨228, "DU/2001/18"⟩, ⟨228, "DU/2008/1227"⟩, ⟨242, "DU/2001/18"⟩, ⟨243, "DU/2008/1227"⟩, ⟨248, "DU/2001/18"⟩, ⟨270, "DU/1997/741"⟩, ⟨275, "DU/1994/414"⟩, ⟨276, "DU/2001/18"⟩, ⟨281, "DU/2001/18"⟩, ⟨288, "DU/2004/880"⟩, ⟨291, "DU/2004/880"⟩, ⟨302, "DU/2008/1227"⟩, ⟨308, "DU/2001/18"⟩, ⟨316, "DU/2001/18"⟩, ⟨317, "DU/2001/18"⟩, ⟨326, "DU/2001/18"⟩, ⟨329, "DU/2001/18"⟩, ⟨332, "DU/2001/18"⟩, ⟨337, "DU/1960/168"⟩, ⟨338, "DU/1960/168"⟩, ⟨349, "DU/2017/1566"⟩, ⟨351, "DU/2017/1566"⟩, ⟨353, "DU/2008/1227"⟩, ⟨359, "DU/1997/348"⟩, ⟨360, "DU/2014/40"⟩, ⟨373, "DU/1997/44"⟩, ⟨390, "DU/2014/40"⟩, ⟨397, "DU/1997/741"⟩, ⟨400, "DU/2017/1566"⟩, ⟨408, "DU/2017/1566"⟩, ⟨413, "DU/1991/444"⟩, ⟨417, "DU/1995/78"⟩, ⟨421, "DU/1997/741"⟩, ⟨423, "DU/1960/168"⟩, ⟨430, "DU/2011/981"⟩, ⟨431, "DU/2011/981"⟩, ⟨435, "DU/2011/981"⟩, ⟨442, "DU/1960/168"⟩, ⟨445, "DU/1960/168"⟩, ⟨447, "DU/2002/1270"⟩, ⟨453, "DU/2008/1227"⟩, ⟨454, "DU/2008/1227"⟩, ⟨455, "DU/2008/1227"⟩, ⟨457, "DU/1960/168"⟩, ⟨458, "DU/1960/168"⟩, ⟨459, "DU/1960/168"⟩, ⟨460, "DU/1960/168"⟩, ⟨463, "DU/2008/1227"⟩, ⟨479, "DU/2019/2019"⟩, ⟨482, "DU/2019/2019"⟩, ⟨483, "DU/2019/2019"⟩, ⟨486, "DU/2019/2019"⟩, ⟨496, "DU/2019/2019"⟩, ⟨499, "DU/2019/2019"⟩, ⟨503, "DU/1964/93"⟩, ⟨530, "DU/2024/1572"⟩, ⟨532, "DU/2024/1572"⟩, ⟨538, "DU/1991/31"⟩, ⟨547, "DU/1997/348"⟩, ⟨549, "DU/2000/1037"⟩, ⟨558, "DU/2003/721"⟩, ⟨559, "DU/2003/789"⟩, ⟨560, "DU/2015/1265"⟩, ⟨614, "DU/2009/1240"⟩, ⟨617, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_789

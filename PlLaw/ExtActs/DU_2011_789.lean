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
  | "DU/2025/393" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2001/18"⟩, ⟨9, "DU/1997/348"⟩, ⟨10, "DU/1997/348"⟩, ⟨16, "DU/2001/18"⟩, ⟨17, "DU/2008/1227"⟩, ⟨20, "DU/2001/18"⟩, ⟨64, "DU/1960/168"⟩, ⟨65, "DU/1960/168"⟩, ⟨72, "DU/2000/1037"⟩, ⟨74, "DU/2000/1037"⟩, ⟨76, "DU/2000/1037"⟩, ⟨78, "DU/2000/1037"⟩, ⟨104, "DU/2005/1399"⟩, ⟨105, "DU/1991/131"⟩, ⟨105, "DU/1989/163"⟩, ⟨105, "DU/2003/717"⟩, ⟨106, "DU/1991/131"⟩, ⟨108, "DU/1995/78"⟩, ⟨108, "DU/2017/1566"⟩, ⟨109, "DU/1991/351"⟩, ⟨109, "DU/2001/627"⟩, ⟨110, "DU/1991/444"⟩, ⟨111, "DU/2003/1568"⟩, ⟨112, "DU/1985/60"⟩, ⟨113, "DU/2003/789"⟩, ⟨115, "DU/2002/1112"⟩, ⟨116, "DU/1997/44"⟩, ⟨117, "DU/2004/880"⟩, ⟨120, "DU/1985/49"⟩, ⟨131, "DU/2001/18"⟩, ⟨132, "DU/2001/18"⟩, ⟨138, "DU/2001/18"⟩, ⟨140, "DU/2001/18"⟩, ⟨141, "DU/2001/18"⟩, ⟨145, "DU/2001/18"⟩, ⟨146, "DU/2001/18"⟩, ⟨147, "DU/2001/18"⟩, ⟨148, "DU/2001/18"⟩, ⟨151, "DU/2001/18"⟩, ⟨155, "DU/2001/18"⟩, ⟨156, "DU/2001/18"⟩, ⟨170, "DU/2003/717"⟩, ⟨199, "DU/1960/168"⟩, ⟨204, "DU/2003/717"⟩, ⟨205, "DU/2015/1777"⟩, ⟨212, "DU/1994/627"⟩, ⟨213, "DU/2003/721"⟩, ⟨214, "DU/2003/789"⟩, ⟨215, "DU/2009/340"⟩, ⟨216, "DU/2010/675"⟩, ⟨231, "DU/2008/1227"⟩, ⟨233, "DU/2001/18"⟩, ⟨233, "DU/2008/1227"⟩, ⟨247, "DU/2001/18"⟩, ⟨248, "DU/2008/1227"⟩, ⟨253, "DU/1991/444"⟩, ⟨275, "DU/1997/741"⟩, ⟨280, "DU/1994/414"⟩, ⟨281, "DU/2001/18"⟩, ⟨286, "DU/2001/18"⟩, ⟨292, "DU/2004/880"⟩, ⟨295, "DU/2004/880"⟩, ⟨306, "DU/2008/1227"⟩, ⟨314, "DU/2017/1566"⟩, ⟨316, "DU/2017/1566"⟩, ⟨318, "DU/2008/1227"⟩, ⟨324, "DU/1997/348"⟩, ⟨325, "DU/2014/40"⟩, ⟨338, "DU/1997/44"⟩, ⟨355, "DU/2014/40"⟩, ⟨362, "DU/1997/741"⟩, ⟨365, "DU/2017/1566"⟩, ⟨373, "DU/2017/1566"⟩, ⟨378, "DU/1991/444"⟩, ⟨382, "DU/1995/78"⟩, ⟨386, "DU/1997/741"⟩, ⟨388, "DU/1960/168"⟩, ⟨395, "DU/2011/981"⟩, ⟨396, "DU/2011/981"⟩, ⟨400, "DU/2011/981"⟩, ⟨407, "DU/1960/168"⟩, ⟨410, "DU/1960/168"⟩, ⟨412, "DU/2002/1270"⟩, ⟨418, "DU/2008/1227"⟩, ⟨419, "DU/2008/1227"⟩, ⟨420, "DU/2008/1227"⟩, ⟨422, "DU/1960/168"⟩, ⟨423, "DU/1960/168"⟩, ⟨424, "DU/1960/168"⟩, ⟨425, "DU/1960/168"⟩, ⟨428, "DU/2008/1227"⟩, ⟨444, "DU/2019/2019"⟩, ⟨447, "DU/2019/2019"⟩, ⟨448, "DU/2019/2019"⟩, ⟨451, "DU/2019/2019"⟩, ⟨461, "DU/2019/2019"⟩, ⟨464, "DU/2019/2019"⟩, ⟨468, "DU/1964/93"⟩, ⟨494, "DU/2024/1572"⟩, ⟨500, "DU/1991/31"⟩, ⟨509, "DU/1997/348"⟩, ⟨511, "DU/2000/1037"⟩, ⟨520, "DU/2003/721"⟩, ⟨521, "DU/2003/789"⟩, ⟨522, "DU/2015/1265"⟩, ⟨575, "DU/2009/1240"⟩, ⟨578, "DU/2009/1240"⟩, ⟨613, "DU/2024/1572"⟩, ⟨614, "DU/2025/393"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_789

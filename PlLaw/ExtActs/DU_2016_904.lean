import PlLaw.Ext

/-! DU/2016/904: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_904
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1684" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/553"⟩, ⟨5, "DU/2007/590"⟩, ⟨6, "DU/1996/492"⟩, ⟨6, "DU/2002/676"⟩, ⟨8, "DU/1997/553"⟩, ⟨18, "DU/2002/676"⟩, ⟨35, "DU/2002/676"⟩, ⟨37, "DU/2002/676"⟩, ⟨47, "DU/2018/646"⟩, ⟨49, "DU/2002/676"⟩, ⟨51, "DU/1997/555"⟩, ⟨95, "DU/2002/676"⟩, ⟨109, "DU/1994/414"⟩, ⟨110, "DU/1985/60"⟩, ⟨111, "DU/2017/1566"⟩, ⟨112, "DU/1997/602"⟩, ⟨112, "DU/1985/60"⟩, ⟨113, "DU/1985/60"⟩, ⟨114, "DU/2001/627"⟩, ⟨129, "DU/1974/141"⟩, ⟨171, "DU/2021/464"⟩, ⟨173, "DU/2021/464"⟩, ⟨174, "DU/2002/1204"⟩, ⟨180, "DU/2021/464"⟩, ⟨203, "DU/1964/93"⟩, ⟨207, "DU/2015/1485"⟩, ⟨208, "DU/2009/504"⟩, ⟨220, "DU/1990/179"⟩, ⟨228, "DU/2013/628"⟩, ⟨245, "DU/1997/555"⟩, ⟨249, "DU/1997/555"⟩, ⟨250, "DU/1997/555"⟩, ⟨264, "DU/1960/168"⟩, ⟨265, "DU/1960/168"⟩, ⟨272, "DU/2002/1270"⟩, ⟨281, "DU/2018/646"⟩, ⟨321, "DU/2024/1684"⟩, ⟨322, "DU/2024/1684"⟩, ⟨324, "DU/2024/1248"⟩, ⟨329, "DU/2002/676"⟩, ⟨331, "DU/2007/590"⟩, ⟨332, "DU/2013/1650"⟩, ⟨333, "DU/1990/179"⟩, ⟨334, "DU/1991/351"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨330, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_904
